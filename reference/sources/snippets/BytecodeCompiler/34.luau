
class Counter
    public label: string
    private _count: number
    private _step: number

    private function _peek(self)
        return self._count
    end

    function __init(self, label)
        self.label = label
        self._count = 0
        self._step = 1
    end

    function bump(self)
        self._count += self._step
    end

    function reset(self)
        self._count, self._step = 0, 1
    end

    function copyFrom(self, other)
        other._count = self._count
    end

    function report(self)
        local peek = self._peek
        return self.label, peek(self), self._count
    end
end

return { Counter = Counter }
    