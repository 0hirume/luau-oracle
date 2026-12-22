
        local function inlinee(a, ...)
            for _ in ... do
                pcall += _
            end
        end

        local function caller()
            inlinee()
        end
    