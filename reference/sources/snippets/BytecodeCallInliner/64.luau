
        local function inlinee(a, ...)
            return a and ...
        end

        local function caller(x)
            local r = inlinee(x)
            return r
        end
    