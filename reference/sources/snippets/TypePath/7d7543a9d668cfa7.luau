
            local x = setmetatable({ x = 123 }, { __index = { x = 'foo' } })
        