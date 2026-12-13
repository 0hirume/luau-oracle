
        local function inlinee(a, x)
            return a - x
        end
        local function caller(x)
            local r = inlinee(0, x)
            return r + x
        end
    