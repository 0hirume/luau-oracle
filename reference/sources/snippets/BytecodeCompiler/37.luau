
        local function test(fn, errf)
            return xpcall(fn, errf, 1, 2, 3)
        end
    