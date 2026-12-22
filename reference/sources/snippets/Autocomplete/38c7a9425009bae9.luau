
        class Counter
            public value: number
            private _count: number

            function __init(self, count: number)
                self.value = count
                self._count = count
            end
        end

        local function inspect(counter: Counter)
            local a = counter.@1;
        end

        local counter = Counter(0)
        local b = counter.@2;
    