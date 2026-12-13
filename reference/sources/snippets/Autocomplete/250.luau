
local function foo(a: (string, ...number) -> (boolean, ...number))
    a()
end

foo(@1)
    