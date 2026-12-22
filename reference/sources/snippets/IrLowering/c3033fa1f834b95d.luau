
local m

local function foo(a: number, b: number)
    m = a - b
    m = m * a + m * b
    return m + a
end
