
        local function inlinee(a, ...)
        end

        local function caller()
            return {inlinee, (inlinee())}
        end
    