
        --!strict

        local function makeValues(): ({ value: number }, string)
            return {value = 42}, "unused"
        end

        export const const1, const2, const3 = makeValues(), makeValues(), makeValues()
    