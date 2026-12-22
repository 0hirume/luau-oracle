
        local function inlinee(a, b)
            local c = a
            a, b = b, c
            return a + b
        end

        local function caller(x)
            local value = inlinee(x, 42)
            return value + 2
        end
    