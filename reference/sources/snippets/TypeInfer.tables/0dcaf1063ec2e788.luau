
        local res = { %s }

        local function check(index: number)
            if res[index] == "foo" then
                print("found a foo!")
            end
        end
    