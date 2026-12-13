
type A<T, U...> = { x: T, y: (U...) -> (), [string]: any }
local a: A<number, ...string>
