
local function foo(a: (number, string) -> string)
    return a(1, "x")
end

foo(function(@1))
    