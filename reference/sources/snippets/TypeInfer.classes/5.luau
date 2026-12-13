
        class Point
            public x: number
            public y: number

            function length(self): number
                return 100
            end

            function __init(self, x: number, y: number)
                self.x = x
                self.y = y
            end
        end

        local p = Point(2, 3)
        local len = p:length()
    