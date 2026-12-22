
local function foo(t: { y: { a: number, b: number, c: number } })
    t.y.a = t.y.b -- this kills 'readonly' state tracking through VM RegisterLink
    t.y.c = 3
end
