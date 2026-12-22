
        local function caller(x)
            repeat
                x = nil
                (function(...) end)()
            until x

            repeat
                local y = {}
            until function() y = nil end
        end
        caller()
    