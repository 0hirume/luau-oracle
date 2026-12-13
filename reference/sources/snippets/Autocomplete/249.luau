
local function foo(a: (string, ...number) -> ...number)
    a()
end

foo(@1)
    