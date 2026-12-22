
local function foo<A>(f: (a: A) -> number, a: A)
	return f(a)
end

foo(@1)
    