
local function foo(a: (foo: number, bar: string) -> (string, number))
    a()
end

foo(@1)
    