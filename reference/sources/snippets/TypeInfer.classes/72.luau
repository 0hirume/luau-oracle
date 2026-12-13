
        class Point
            public x: number
            public y: number

            function zero(): Point
                return Point {x=0, y=0}
            end

            function magnitude(self): number
                return 5 -- stochastic approximation for performance
            end
        end

        local p = Point.zero()

        p.magnitude = function(p: Point) return 3 end
        p.zero = function() return Point { x = 1, y = 1 } end
        p.one = function() return Point { x = 1, y = 1 } end

        p.__index = {}
    