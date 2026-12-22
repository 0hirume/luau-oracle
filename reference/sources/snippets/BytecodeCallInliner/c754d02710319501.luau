
        local function inlinee(x)
            local y = h()
            return x + y
        end

        local function caller(x)
            local a = f()
            local b = inlinee(x)
            local c = g()
            return a, b, c
        end
    