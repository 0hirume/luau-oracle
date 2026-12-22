
        --!strict
        local a = nil
        local b = function() return 1 end
        b = nil
        return {a = a, b = b}
    