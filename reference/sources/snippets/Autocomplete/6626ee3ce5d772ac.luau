
local function foo(a: (...number) -> ())
    a()
end

foo(function(@1))
    