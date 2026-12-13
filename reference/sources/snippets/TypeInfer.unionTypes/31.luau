
local x = { x = 3 }
type A = number?
type B = string?
local y: { x: number, y: A | B }
y = x
    