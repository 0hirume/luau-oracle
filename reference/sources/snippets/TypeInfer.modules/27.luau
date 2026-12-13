
local y = setmetatable({}, {})
export type Type = { x: typeof(y) }
return { x = y }
    