
local t = setmetatable({}, { __mode = "v" })

local function f()
    table.insert(t, {})
    print(#t * 100)
end
    