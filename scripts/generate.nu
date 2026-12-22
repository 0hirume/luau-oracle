use std/assert

const ROOT: string = path self | path dirname | path dirname
const BUILD: string = $ROOT | path join build
const REFERENCE: string = $ROOT | path join reference
const SOURCES: string = $REFERENCE | path join sources
const UPSTREAM: string = $ROOT | path join vendor luau tests
const RAW: string = '(?s)R"(?<delimiter>[A-Za-z_]*)\((?<body>.*?)\)\k<delimiter>"'
const QUOTED: string = '(?<![\w.>])(?:check|checkRecovery|checkWithOptions|columnOfEndBraceError|compile|compileFunction|compileFunction0|compileOrThrow|expectParseExpr|expectParseStatement|lint|matchParseError|matchParseErrorPrefix|parse|parseEx|tryParse)\(\s*(?:bcb,\s*)?(?<literals>"(?:[^"\\\n]|\\.)*"(?:\s*"(?:[^"\\\n]|\\.)*")*)\s*[,)]'
const LITERAL: string = '"(?<body>(?:[^"\\\n]|\\.)*)"'
const PIECE: string = '(?<plain>[^\\]+)|\\x(?<hexadecimal>[0-9A-Fa-f]{2})|\\(?<escape>.)'

def --env developer []: nothing -> nothing {
    if $nu.os-info.name != windows {
        return
    }

    let installer: path = $env | get 'ProgramFiles(x86)' | path join 'Microsoft Visual Studio' Installer vswhere.exe

    let tools: string = (
        ^$installer -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
        | str trim
    )

    assert ($tools | is-not-empty) "Visual Studio C++ build tools are not installed"

    cmd /d /c ($tools | path join VC Auxiliary Build vcvars64.bat) >nul '&&' set
    | lines
    | parse '{name}={value}'
    | where name not-in [PWD FILE_PWD CURRENT_FILE]
    | transpose --header-row --as-record
    | load-env
}

def build []: nothing -> nothing {
    developer

    let compilers: record<C: string, CXX: string> = if $nu.os-info.name == windows {
        let compiler: string = (clang -print-prog-name=clang-cl | str trim) + .exe
        {C: $compiler, CXX: $compiler}
    } else {
        {C: clang, CXX: clang++}
    }

    cmake --fresh -S $ROOT -B $BUILD -G Ninja -DCMAKE_BUILD_TYPE=Release $"-DCMAKE_C_COMPILER=($compilers.C)" $"-DCMAKE_CXX_COMPILER=($compilers.CXX)"
    cmake --build $BUILD --target oracle
}

def files []: nothing -> list<record<name: string, mode: string>> {
    git -C $UPSTREAM ls-files -- "*.luau" "*.lua"
    | lines
    | sort
    | each {|file|
        let target: path = $SOURCES | path join $file

        mkdir ($target | path dirname)
        cp ($UPSTREAM | path join $file) $target

        {name: $file mode: (if ($file | str starts-with conformance/) { "mutate" } else { "keep" })}
    }
}

def unescape []: string -> binary {
    parse --regex $PIECE
    | each {|piece|
        if ($piece.plain | is-not-empty) {
            $piece.plain | into binary
        } else if ($piece.hexadecimal | is-not-empty) {
            $piece.hexadecimal | decode hex
        } else {
            match $piece.escape {
                "n" => 0x[0a]
                "r" => 0x[0d]
                "t" => 0x[09]
                "v" => 0x[0b]
                "\"" | "'" | "\\" => ($piece.escape | into binary)
                _ => { error make {msg: $"unknown C++ escape \\($piece.escape)"} }
            }
        }
    }
    | bytes collect
}

def bodies []: string -> list<binary> {
    let text: string = $in
    let raw: list<binary> = $text | parse --regex $RAW | get body | each { into binary }

    let quoted: list<binary> = (
        $text
        | parse --regex $QUOTED
        | get literals
        | each { parse --regex $LITERAL | get body | each { unescape } | bytes collect }
    )

    $raw ++ $quoted
}

def snippets []: nothing -> list<record<name: string, mode: string>> {
    let target: path = $SOURCES | path join snippets

    ls $UPSTREAM
    | where ($it.name | str ends-with .test.cpp)
    | sort-by name
    | each {|entry|
        let stem: string = $entry.name | path basename | str replace .test.cpp ""

        open --raw $entry.name
        | decode utf-8
        | bodies
        | each {|body| {stem: $stem body: $body} }
    }
    | flatten
    | uniq-by body
    | group-by stem
    | items {|stem, entries|
        let directory: path = $target | path join $stem

        mkdir $directory

        $entries
        | each {|entry|
            let file: string = $"($entry.body | hash sha256 | str substring 0..<16).luau"
            $entry.body | save --raw --force ($directory | path join $file)
            {name: $"snippets/($stem)/($file)",  mode: keep}
        }
    }
    | flatten
}

def oracle []: nothing -> string {
    let suffix: string = if $nu.os-info.name == windows { ".exe" } else { "" }

    $BUILD | path join bin $"oracle($suffix)"
}

def dump [name: string]: list<record<name: string, mode: string>> -> nothing {
    let manifest: path = $BUILD | path join $"($name).manifest"
    let output: path = $REFERENCE | path join $"($name).txt"

    $in | each {|input| $"($input.name)\t($input.mode)" } | str join (char newline) | save --raw --force $manifest
    ^(oracle) $SOURCES $manifest $output
}

def main []: nothing -> nothing {
    build

    if ($REFERENCE | path exists) {
        rm --recursive $REFERENCE
    }

    mkdir $SOURCES

    for license in [LICENSE.txt lua_LICENSE.txt] {
        cp ($ROOT | path join vendor luau $license) ($REFERENCE | path join $license)
    }

    files | dump files
    snippets | dump snippets
    ^(oracle) globals ($REFERENCE | path join globals.txt)

    let version: string = git -C ($ROOT | path join vendor luau) describe --tags | str trim
    assert ($version | is-not-empty) "Luau checkout has no version tag"
    print $"Generated reference from Luau ($version)"
}
