
        type Identity = setmetatable<{}, { __index: {} }>
        type FooBar = setmetatable<{}, Identity>
    