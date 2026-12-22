--!strict
class Bar
    public value: number
    function new()
        return Bar { value = 0 }
    end
end

local _ = Bar.new()

Bar.@1
