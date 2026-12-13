
        class Foo
            public x: number
            public y: number
            function __init(self, b: boolean)
                self.x = if b then 0 else 2
                self.y = self.x
            end
        end
    