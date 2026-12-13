
local x
x = {}
local function f()
    x[1] = math.abs(42)
end
function foo()
    x[2] = ''
    for i = 1, 10000 do x[2] ..= '1234567890' end
end
foo()

class HeapClass
    public value
    private _hidden

    public function __init(self, val)
        self.value = val
        self._hidden = val
    end

    private function _tag(self)
        return self._hidden
    end

    function tag(self)
        return self:_tag()
    end
end
local object = HeapClass(x)

return f, object
