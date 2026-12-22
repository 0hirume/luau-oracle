
        class Foo
            public values: {number}
            function __init(self, ...: number)
                self.values = {...}
            end
        end

        local f = Foo(3, 4, 5) -- OK
        local g = Foo(3, 4, 5, "six") -- Error
    