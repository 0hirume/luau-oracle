
local function foo() return 4 end
local x = foo()
local function bar() return x + foo() end
