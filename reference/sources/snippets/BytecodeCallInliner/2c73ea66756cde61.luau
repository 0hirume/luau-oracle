
        local function inlinee(...)
            return {...}
        end

        local function caller()
            inlinee()
        end
    