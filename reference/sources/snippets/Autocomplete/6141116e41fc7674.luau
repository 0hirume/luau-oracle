
        open class Base
            function baseStatic(): string
                return "base"
            end

            private function _helper(): number
                return 0
            end

            function inspect(self)
                local class Derived extends Base
                    function derivedStatic(): string
                        return "derived"
                    end
                end

                local a = Base.@1;
                local b = Derived.@2;
            end
        end
    