
local function foo(a: () -> (string, number))
    a()
end

foo(@1)
    