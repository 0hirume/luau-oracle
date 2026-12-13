
        class Point
            public x: number
            public y: number

            function __tostring(self): string
                return `Point x={self.x} y={self.y}`
            end
        end

        return {Point=Point}
    