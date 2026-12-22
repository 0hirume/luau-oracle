
local function foo(a: (number, bar: string) -> (string, number))
    a()
end

foo(@1)
    