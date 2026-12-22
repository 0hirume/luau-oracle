
        open class Base
            public baseValue: number

            function baseMethod(self): number
                return self.baseValue
            end
        end

        open class Middle extends Base
            public middleValue: string

            function middleMethod(self): string
                return self.middleValue
            end
        end

        class Derived extends Middle
            public derivedValue: boolean

            function derivedMethod(self)
                self.@5
            end
        end

        local function inspect(base: Base, middle: Middle, derived: Derived)
            local a = base.@1
            local b = middle.@2
            local c = derived.@3;
            derived:@4
        end
    