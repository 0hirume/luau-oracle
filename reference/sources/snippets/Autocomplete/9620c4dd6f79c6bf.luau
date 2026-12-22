
local function foo<A>(f: () -> A)
	return f()
end

foo(@1)
    