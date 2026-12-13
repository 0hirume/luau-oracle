
            local function inlinee(...)
                repeat
                    local a = ...
                    while a do break end
                until false
            end

            local function caller()
                inlinee()
            end
    