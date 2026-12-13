
        class Foo
            public x: number
            public y: number
            function __init(self, b: boolean)
                if b then
                    self.x = 0
                else
                    self.x = 2
                end
                self.y = self.x
            end
        end
    