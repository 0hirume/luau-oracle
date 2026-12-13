
        local something

        class Foo
            public xy: number
            function __init(self)
                something = self["x" .. "y"]
            end
        end
    