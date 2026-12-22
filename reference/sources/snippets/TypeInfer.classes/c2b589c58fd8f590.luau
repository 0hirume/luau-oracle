
class Point
    public x
    public y

    function __eq(self, other: Point): boolean
        return self.x == other.x and self.y == other.y
    end
    function zero(): Point
        return Point { x = 0, y = 0 }
    end
end

local p1 = Point { x = 1, y = 2 }
local p2 = Point { x = 1, y = 2 }
local _ = p1 == p2
local _ = p1 ~= Point.zero()
