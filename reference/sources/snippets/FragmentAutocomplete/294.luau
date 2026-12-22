
type Test = {name: string, age: number}
local function getTester(): Test? return nil end
local function sample()
    while local outer = getTester() do
        while local inner = getTester() do

        end
    end
end
