
        local class Point
            public x
            public y
        end

        local function inlinee(Class, x)
            local result = Class { x = x, y = 42 }
            return result
        end

        local function caller(x)
            local marker = "caller"
            local value = inlinee(Point, x)
            return marker, value
        end
    