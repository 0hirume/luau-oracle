
local function foo(a: (foo: number, bar: string) -> ())
    a()
end

foo(function(@1))
    