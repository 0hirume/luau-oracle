
local function foo(a: () -> ())
    a()
end

foo(@1)
    