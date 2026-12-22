
        open class Base
            public baseValue: number

            function baseMethod(self): number
                return self.baseValue
            end

            function baseStatic(): string
                return "base"
            end
        end

        class Derived extends Base
            public derivedValue: string

            function derivedMethod(self): string
                return self.derivedValue
            end

            function derivedStatic(): string
                return "derived"
            end
        end

        local a = Derived.@1
    