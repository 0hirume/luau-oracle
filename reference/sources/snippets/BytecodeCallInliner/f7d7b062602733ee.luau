
        local function inlinee(a, b)
            return a + (b or 42)
        end
    
        local function caller(x)
            local result = inlinee(x)
            return result + 2
        end
    