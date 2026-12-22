
        local function inlinee(a, b)
            return a + (b or 42)
        end

        local function caller(x)
            local value = inlinee(x)
            return value + 2
        end
    