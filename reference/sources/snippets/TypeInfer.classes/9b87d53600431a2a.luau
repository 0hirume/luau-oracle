
class Point
    public x
    public y

    function magnitude(self): number
        return sqrt(self.x * self.x + self.y * self.y)
    end

    function zero(): Point
        return Point { x = 0, y = 0 }
    end

    function __tostring(self): string
        return `Point(x={self.x}, y={self.y})`
    end

end

local p = Point
