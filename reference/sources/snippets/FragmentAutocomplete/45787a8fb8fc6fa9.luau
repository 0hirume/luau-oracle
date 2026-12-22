
type Test = {name: string, age: number}
local function getTester(): Test? return nil end
local function sample()
    if local outer = getTester() then
        if local inner = getTester() then
            @1
        end
    end
end
