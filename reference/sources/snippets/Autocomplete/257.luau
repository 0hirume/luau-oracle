
local function foo(a: () -> { x: number, y: number }) return {x=2, y = 3} end
foo(@1)
    