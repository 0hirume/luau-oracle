
        --!strict

        local function makeValues(): ({ value: number }, string)
            return {value = 42}, "unused"
        end

        export const constDirect = makeValues()
        export local localDirect = makeValues()
        local indirect = makeValues()
        export const constAlias = indirect
        export local localAlias = indirect
    