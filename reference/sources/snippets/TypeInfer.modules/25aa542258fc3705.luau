
        --!strict
        local function huh(): (string, boolean)
            return "huh", false
        end

        export local a, b, c = 42, huh()
    