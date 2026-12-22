
        type Identity = setmetatable<{}, { __metatable: "blocked" }>
        type Bad = setmetatable<Identity, { __index: {} }>
    