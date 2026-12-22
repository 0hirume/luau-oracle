
local function foo(a: (...number) -> (string, number))
    a()
end

foo(@1)
    