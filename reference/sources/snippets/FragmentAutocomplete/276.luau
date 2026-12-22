
type Test = {name: string, age: number}
local function getTester(): Test? return nil end
local function sample()
    if local thenBinding = getTester() then
        @1
    elseif local elseifBinding = getTester() then
        @2
    end
end
