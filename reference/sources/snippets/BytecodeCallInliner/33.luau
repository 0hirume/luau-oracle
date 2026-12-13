
        local function inlinee(a, b)
            return a / b
        end

        local function caller(x)
            local result = inlinee(10, 0)
            return result + x
        end
    