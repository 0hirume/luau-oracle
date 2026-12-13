
        open class Base
            public x
        end
        local t = {x = Base}
        class Derived extends t.x
            public y
        end
        local a, b = Derived.foo, Derived.bar
        t.y = a
        t.z = b
    