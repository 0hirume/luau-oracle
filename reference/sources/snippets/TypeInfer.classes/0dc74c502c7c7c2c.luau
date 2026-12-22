
        local something

        class Foo
            public x: number
            public y: number
            function __init(self)
                self.x = 0
                something = self.x
                something = self.y
                self.y = 1
            end
        end
    