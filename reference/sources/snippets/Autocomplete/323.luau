
        local Base = { baseProp = 5 }
        local Meta = setmetatable({ __index = Base }, {})
        local obj = setmetatable({}, Meta)
        obj.@1
    