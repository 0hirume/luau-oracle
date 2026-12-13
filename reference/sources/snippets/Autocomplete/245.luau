
local function foo(a: (number, string) -> (string, number))
    a()
end

foo(@1)
    