
            local function inlinee(a)
                if a then
                    return 1
                else
                    return 2
                end
            end

            local function caller()
                local t = true
                local res = inlinee(t)
                return res
            end
            