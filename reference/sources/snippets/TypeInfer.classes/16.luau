
class Point
    public x
end

local function f(t: { x: Point? })
    if t.x and class.isa(t.x, Point) then
        local s = t.x
    end
end
