
        class Point
            public x: number?
            public y: number?
            function magnitude(self): number
                return math.sqrt(self.x * self.x + self.y * self.y)
            end
        end
    