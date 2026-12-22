
        type Test = {name: string, age: number}
        local function getTester(): Test? return nil end
        local function sample()
            while local myTest = getTester() do
                print(myTest.@1)
            end
        end
    