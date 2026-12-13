
        local function inlinee(l0, ...)
            (function(value: Vector3, ...)
                vector.dot({}, "")
            end)("")

            while false do
            end
        end

        local function caller()
            inlinee()
        end
    