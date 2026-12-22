
local function foo(t: { y: { z: number } })
    t.y[1] = t.y.z
    t.y[2] = 20
end
