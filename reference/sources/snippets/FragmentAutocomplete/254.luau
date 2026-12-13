
type Test = {name: string, age: number}
local function getTester(): Test? return nil end
local function sample()
    if local thenBinding = getTester() then

    elseif local elseifBinding = getTester() then

    end
end
