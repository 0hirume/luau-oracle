
        local function inlinee(a, b)
            return a + b
        end

        local function caller(x, y)
            local res = inlinee(x, y)
            return res
        end
    