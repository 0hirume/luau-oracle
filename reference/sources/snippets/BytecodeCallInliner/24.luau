
        local function inlinee(n)
            local sum = 0
            for i = 1, n do
                for j = 1, i do
                    sum = sum + j
                end
            end
            return sum
        end

        local function caller(x)
            local r = inlinee(x)
            return r
        end
    