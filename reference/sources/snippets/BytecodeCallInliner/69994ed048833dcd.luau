
        local function inlinee(a, b)
            if b < 0 then return a - b end
            return a + b, 12
        end
    
        local function caller(x)
            local result = inlinee(x, 42)
            return result + 2
        end
    