
        local f

        function g()
            f()
        end

        f = function() end
    