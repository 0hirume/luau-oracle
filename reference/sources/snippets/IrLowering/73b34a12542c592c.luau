
class C
    private _x: number
    private function _helper(self)
        return self._x
    end
    function set(self, x)
        self._x = x
    end
    function get(self)
        return self:_helper()
    end
end
