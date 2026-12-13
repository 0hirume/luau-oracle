
        local function inlinee(t, x)
            return t.v + x
        end
    
        local function caller(x)
            local t = {v = 7, inlinee = inlinee}
            local result = t:inlinee(42)
            return result + 2
        end
    