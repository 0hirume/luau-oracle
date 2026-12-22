--!strict
        open class Base
            public baseValue: number
            private _baseValue: number

            function inspect(self)
                local class Derived extends Base
                    public derivedValue: string
                end

                local function peek(derived: Derived)
                    local a = self.@1;
                    local b = derived.@2;
                end
            end
        end
