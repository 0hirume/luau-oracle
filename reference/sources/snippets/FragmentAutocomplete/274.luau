
type Test = {name: string, age: number}
local function getTester(): Test? return nil end
local function sample()
    while local outer = getTester() do
        while local inner = getTester() do
            @1
        end
    end
end
