
        local function inlinee(a, b)
            if a < b then
                return a
            end
            return b
        end

        local function caller()
            local res = inlinee(3, 10)
            return res
        end
    