
local function foo(a: (string, ...number) -> (string, number))
    a()
end

foo(@1)
    