
local math = math
global = math

function bar()
    local global = math.max(5, 1)
    return global
end

return bar()
