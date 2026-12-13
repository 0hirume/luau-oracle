
class Point
    public x
    public y
end

local function f(v: Point | string)
    if class.isinstance(v, Point) then
        v.@1
    end
end
