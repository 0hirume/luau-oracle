
local ModuleTable = {}
function ModuleTable:GenericFunctionInsideATable<T>(value: T): T
    return value
end

local myString = "hello"
local myNumber = 42
ModuleTable:GenericFunctionInsideATable<<string>>(@1)
    