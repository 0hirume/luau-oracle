--!strict
open class Base
    public baseValue: number
    private _baseValue: number
end

class Derived extends Base
    public derivedValue: string
    private _derivedValue: string

    function inspect(self, base: Base)


    end
end
