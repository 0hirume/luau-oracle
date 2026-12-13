
local function foo(a: () -> ())
    a()
end

foo(function(@1))
    