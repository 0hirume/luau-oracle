
        local function inlinee(a, b)
            return (a + b) * 2
        end

        local function caller(x)
            local result = inlinee(10, 11)
            return result + x
        end
    