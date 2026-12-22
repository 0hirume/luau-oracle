
        local function doSomething(x: any) end

        class Foo
            function __init(self)
                doSomething(self)
            end
        end
    