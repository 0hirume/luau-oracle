
        open class Base
            function identify(self): string | number
                return 0
            end
        end

        class Derived extends Base
            function identify(self): string
                return "derived"
            end
        end

        local function inspect(base: Base, derived: Derived)
            base:@1;
            derived:@2
        end
    