
        local function f()
            try return catch e then end
            try return 1 catch e then end
            try
                if x then return end
                return
            catch err then
                return err
            end
        end
    