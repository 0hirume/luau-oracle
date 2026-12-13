
        local function inlinee(...)
            local t = {1, 2, ...}
            return t[3]
        end

        local function caller()
            local result = inlinee(10, 20, 30)
            return result
        end
    