
local function foo(name, a, b, ...)
    name = typeof((...))
    a = a + 1
    a, b = ...
    return name == "number"
end
