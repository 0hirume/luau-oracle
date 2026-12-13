
        local module = {}

        @deprecated
        function module:foo(arg: string?): number?
            return 0
        end

        type A = typeof(module) & {}
        type B = (A | { }) & {}

        local intersection = module :: B
        intersection:foo()

        local union = module :: B | { foo: typeof(module.foo), extra: boolean }
        union:foo()

        type WithMetatable = setmetatable<B, {}>
        local withMetatable: WithMetatable = nil :: any
        withMetatable:foo()

        type WithIndex = setmetatable<{}, { __index: B }>
        local withIndex: WithIndex = nil :: any
        withIndex:foo()
    