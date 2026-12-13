
local m = 1

local function foo(a: number, b: number)
    return m * a + m * b
end

function setm(x) m = x end
