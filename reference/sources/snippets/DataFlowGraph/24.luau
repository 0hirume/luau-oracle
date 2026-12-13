
        local f
        function f()
            if cond() then
                f()
            end
        end
        f = 5
    