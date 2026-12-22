
local function foo(t: vector)
    t = t * 2
    return vector.create(t.x, t.y, t.x)
end
