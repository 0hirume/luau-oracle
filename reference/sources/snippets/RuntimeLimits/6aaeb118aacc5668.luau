
        type T = { foo: number } | { bar: number } | { baz: number }
        type U = { oof: number } | { rab: number } | { zab: number }
        type TU = T & U
        local function check(t: TU): boolean
            return t == nil
        end
    