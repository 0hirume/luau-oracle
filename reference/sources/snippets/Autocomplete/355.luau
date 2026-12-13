
        type Test = {name: string, age: number}
        local function getTester(): Test? return nil end
        local function sample()
            while local myTest = getTester() do
                myTest.@1
            end
        end
    