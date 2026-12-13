
            local function inlinee(a)
                local sum = 0
                for i = 1, a do
                    sum = sum + i
                end
                return sum
            end

            local function caller()
                local t = 10
                local res = inlinee(t)
                return res
            end
            