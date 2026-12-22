
class PrivateCallback
    private _cb
    public str: string

    function __init(self, str, prefix)
        self._cb = function(self, suffix)
            return prefix .. self.str .. suffix
        end
        self.str = str
    end

    function rebind(self, cb)
        self._cb = cb
    end

    function invoke(self, suffix)
        return self:_cb(suffix)
    end
end
