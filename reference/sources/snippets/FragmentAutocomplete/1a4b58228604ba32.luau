--!strict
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

    end
end

local function inspect(base: Base, middle: Middle, derived: Derived)




end
