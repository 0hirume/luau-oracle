
local function foo(a: (foo: number, string) -> (string, number))
    a()
end

foo(@1)
    