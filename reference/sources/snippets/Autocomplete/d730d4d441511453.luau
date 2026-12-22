
local a = { x = 2, y = 3 }
type A = typeof(a)
local b: nil | A = a
return b.@1
    