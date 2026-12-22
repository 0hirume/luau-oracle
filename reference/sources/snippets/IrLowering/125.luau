
local function test(t: { x: number, y: number })
    t.x, t.y = t.y, t.x
end
