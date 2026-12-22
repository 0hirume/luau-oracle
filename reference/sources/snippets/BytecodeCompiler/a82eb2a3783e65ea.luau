
        class Point
            public x
            public y

            function magnitude(self)
                return math.sqrt(self.x * self.x + self.y * self.y)
            end

            function __mul(self, other)
                return Point { x = self.x * other.x, y = self.y * other.y }
            end

            function __add(self, other)
                return Point { x = self.x + other.x, y = self.y + other.y }
            end

            function __eq(self, other)
                return self.x == other.x and self.y == other.y
            end

            function zero()
                return Point { x = 0, y = 0 }
            end

            function asserttriple(self)
                local mag = self:magnitude()
                assert(mag == math.ceil(mag), "Not a pythagorean triple!")
            end

            function __tostring(self)
                return `Point(x={self.x}, y={self.y})`
            end

        end

        print(Point)

        return { Point = Point }
    