
type Packed<T...> = (T...)->(T...)
local a: Packed<>
local b: Packed<(number, string)>
    