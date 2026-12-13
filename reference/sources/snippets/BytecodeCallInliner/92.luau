
        local function f7(a8)
            for _ = 0, 4 do
                local function f12() end
                for _ = 0, 4 do
                    local C14 = {}
                    C14.__index = C14
                    setmetatable(C14, { __index = f12 })
                end
            end
            local v20 = { [a8] = function(self) end }
        end
        f7(-1844856569)
    