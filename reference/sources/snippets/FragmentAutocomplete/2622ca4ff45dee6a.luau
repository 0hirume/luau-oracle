--!strict
type Foo = { x: number, y: string }

function t(body: Foo)
    local bim: Foo = body

    if bim then
        return
    end
end
