
        local function inlinee(a, b)
            return a + b
        end
    
        local function caller(x)
            local result = inlinee(x, 42)
            return result + 2
        end
    