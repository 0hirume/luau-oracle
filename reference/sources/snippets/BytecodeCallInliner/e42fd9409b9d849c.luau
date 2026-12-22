
        local function inlinee(a)
            if a == nil then
                return 0
            end
            return 1
        end

        local function caller()
            local res = inlinee()
            return res
        end
    