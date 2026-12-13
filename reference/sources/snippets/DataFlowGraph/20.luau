
        local x = 5

        function f()
            print(x)
            x = nil
        end

        f()
        x = "five"
    