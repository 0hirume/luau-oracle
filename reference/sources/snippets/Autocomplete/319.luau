
        open class Base
            public baseValue: number
            private _baseValue: number
        end

        class Derived extends Base
            public derivedValue: string
            private _derivedValue: string

            function inspect(self, base: Base)
                local a = self.@1;
                local c = base.@2;
            end
        end
    