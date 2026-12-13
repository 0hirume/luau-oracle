
local function foo<A>(a: (...A) -> number, ...: A)
	return a(...)
end

foo(@1)
    