
        local function inlinee(flag)
            if flag == true then return 1 else return 2 end
        end
        local function caller(x)
            local r = inlinee(true)
            return r + x
        end
    