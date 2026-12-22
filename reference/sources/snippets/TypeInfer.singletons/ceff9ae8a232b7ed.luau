
        local function foo(f, x)
            if x == "hi" then
                f(x)
                f("foo")
            end
        end
    