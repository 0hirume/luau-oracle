
        local function doSomething(...: any) end

        class Foo
            public x: number
            public y: number?
            public z: any
            public w: unknown
            function __init(self)
                doSomething(self.x, self.y, self.z, self.w)
            end
        end
    