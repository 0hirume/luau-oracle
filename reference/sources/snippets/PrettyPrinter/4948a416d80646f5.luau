
        local function foo(x: unknown): negate<false?>
            assert(x)
            local b:negate<false?>=x
            return b
        end
    