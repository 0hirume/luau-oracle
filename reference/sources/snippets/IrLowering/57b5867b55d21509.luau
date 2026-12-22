
local function foo(n: vector, b: vector, t: vector)
    return n:Cross(t):Dot(b) + 1
end
