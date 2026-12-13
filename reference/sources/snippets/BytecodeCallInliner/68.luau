
        local function inlinee(a, x)
            return a / x
        end
        local function caller(x)
            local r = inlinee(1, x)
            return r + x
        end
    