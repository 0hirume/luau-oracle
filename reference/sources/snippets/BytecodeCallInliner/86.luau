
        local function inlinee(x)
            return x + 1
        end

        local function caller(x)
            local a = f()
            local b = inlinee(x)
            local c = g()
            return a, b, c
        end
    