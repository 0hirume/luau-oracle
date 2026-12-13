
        local something

        class Foo
            public x: number
            function __init(self)
                something = self["x"]
            end
        end
    