
        class Foo
            public x: number
            public y: string
            public values: {number}
            function __init(self, x: number, y: string, ...: number)
                self.x = x
                self.y = y
                self.values = {...}
            end
        end

        local f = Foo(3, "four", 5) -- OK
        local g = Foo(3, "four", 5, "six") -- Error
    