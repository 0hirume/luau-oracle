
        local function inlinee(s)
            if s == "yes" then
                return 1
            end
            return 0
        end

        local function caller()
            local res = inlinee("yes")
            return res
        end
    