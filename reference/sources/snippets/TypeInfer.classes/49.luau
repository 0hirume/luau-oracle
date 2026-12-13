
        local function doSomething(x: unknown) end

        class Foo
            public x: number
            public y: string?
            function __init(self)
                self.x = 0
                doSomething(self)
            end
        end
    