
            local function inlinee(a)
                if a then
                    if a > 1 then
                        return 3
                    else
                        return 1
                    end
                else
                    return 2
                end
            end

            local function caller()
                local res = inlinee(5)
                return res
            end
            