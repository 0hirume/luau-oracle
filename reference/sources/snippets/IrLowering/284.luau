
local function foo(a: boolean, b: number, c: number)
    local x = if a then b else c
    return x + 1
end
