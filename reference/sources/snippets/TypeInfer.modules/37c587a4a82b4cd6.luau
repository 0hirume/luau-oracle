
        --!strict
        local function huh()
            return 42, "huh", false
        end

        export local a, b, c = huh()
    