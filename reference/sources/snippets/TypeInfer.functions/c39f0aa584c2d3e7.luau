
        local foo

        foo():bar(function()
            return foo()
        end)
    