
local function foo(a: number, b: number)
    return bit32.extract(a, b, 4)
end
