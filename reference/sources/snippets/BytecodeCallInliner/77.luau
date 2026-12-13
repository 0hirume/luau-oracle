
        local function inlinee(values)
            for _ in values do
            end
        end

        local function caller(x)
            inlinee(x)
            return 1
        end
    