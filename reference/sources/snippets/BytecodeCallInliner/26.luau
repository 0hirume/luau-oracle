
        local function inlinee(t)
            local sum = 0
            for _, row in t do
                for _, value in row do
                    sum = sum + value
                end
            end
            return sum
        end

        local function caller(x)
            local result = inlinee(x)
            return result
        end
    