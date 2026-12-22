
        local function inlinee(a, b)
            if a == b then
                return 1
            end
            return 2
        end

        local function caller()
            local res = inlinee(7, 7)
            return res
        end
    