
        local function fn(a, b)
            local s = a + b
            local acc = 0
            repeat acc += s until acc < 100
            return acc
        end
    