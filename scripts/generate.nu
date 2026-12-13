use std/assert

const ROOT: string = path self | path dirname | path dirname
const BUILD: string = $ROOT | path join build
const REFERENCE: string = $ROOT | path join reference
const SOURCES: string = $REFERENCE | path join sources
const UPSTREAM: string = $ROOT | path join vendor luau tests
const SNIPPET: string = '(?s)R"(?<delimiter>[A-Za-z_]*)\((?<body>.*?)\)\k<delimiter>"'

def build []: nothing -> nothing {
    cmake -S $ROOT -B $BUILD -DCMAKE_BUILD_TYPE=Release
    cmake --build $BUILD --config Release --target oracle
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

def snippets []: nothing -> list<record<name: string, mode: string>> {
    let target: path = $SOURCES | path join snippets

    ls $UPSTREAM
    | where ($it.name | str ends-with .test.cpp)
    | sort-by name
    | each {|entry|
        let stem: string = $entry.name | path basename | str replace .test.cpp ""

        open --raw $entry.name
        | parse --regex $SNIPPET
        | get body
        | each {|body| {stem: $stem body: $body} }
    }
    | flatten
    | uniq-by body
    | group-by stem
    | items {|stem, entries|
        let directory: path = $target | path join $stem

        mkdir $directory

        $entries
        | enumerate
        | each {|entry|
            let file: string = $"($entry.index + 1).luau"
            $entry.item.body | save --raw --force ($directory | path join $file)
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
