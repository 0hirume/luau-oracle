
type Test = {name: string, age: number}
local function getTester(): Test? return nil end
local function sample()
    if false then
    elseif local myTest = getTester() then
        myTest.@1
    end
end
