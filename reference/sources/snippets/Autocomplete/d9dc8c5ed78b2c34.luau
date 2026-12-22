
        type Test = {name: string, age: number}
        local function getTester(): Test? return nil end
        local function sample()
            if local myTest = getTester() then
                @1
            end
        end
    