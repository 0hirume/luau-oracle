
        local function caller()
            local f = function() end
            while true do
                local cap = function() f = f end
                f()
            end
        end
        caller()
    