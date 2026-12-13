
        local function f<a, b...>(x: a, ...): (a, a, b...)
            return x, x, ...
        end
    