
        local function inlinee(values)
            for first, second, third in values do
                return first, second, third
            end
        end

        local function caller(x)
            local first, second, third = inlinee(x)
            return first or second or third
        end
    