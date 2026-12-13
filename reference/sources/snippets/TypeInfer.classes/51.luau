
        local something

        class Foo
            public x: string & any
            function __init(self)
                something = self.x
            end
        end
    