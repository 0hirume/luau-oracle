
local function foo(a: (number, string) -> ())
    a()
end

foo(function(@1))
    