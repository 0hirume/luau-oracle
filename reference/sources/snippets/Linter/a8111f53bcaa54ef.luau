
        local module = {}

        @deprecated
        function module:foo(arg: string?): number?
            return 0
        end

        local intersection = module :: typeof(module) & {}
        intersection:foo()

        local union = module :: typeof(module) | { foo: typeof(module.foo), extra: boolean }
        union:foo()

        type WithMetatable = setmetatable<typeof(module), {}>
        local withMetatable: WithMetatable = nil :: any
        withMetatable:foo()

        type WithIndex = setmetatable<{}, { __index: typeof(module) }>
        local withIndex: WithIndex = nil :: any
        withIndex:foo()
    