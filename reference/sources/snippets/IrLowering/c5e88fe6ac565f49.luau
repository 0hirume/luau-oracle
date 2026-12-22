
local function foo(a)
    local name = typeof(a)
    a = 1
    return name == "number"
end
