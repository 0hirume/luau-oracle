
type foo = bar
type bar = foo

local function meow(foo: foo, bar: bar)
  return foo + bar
end
