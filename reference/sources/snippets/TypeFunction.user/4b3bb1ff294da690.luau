
type Test<T> = rawget<T, "a">

type function foo(t)
    return Test(t)
end

export type function bar(t)
    return foo(t)
end

local x: bar<{ a: number }> = 2
return {}
    