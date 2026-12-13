
        class Point
            public x: number
            public y: number

            function zero(): Point
                return Point {x=0, y=0}
            end
        end

        local p = Point.zero()
        local a = p.z
        local b = Point.z
    