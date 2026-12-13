
        local f
        f = 5
        function f()
            if cond() then
                f()
            end
        end
    