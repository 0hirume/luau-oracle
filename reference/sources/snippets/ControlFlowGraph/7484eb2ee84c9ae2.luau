
local x: unknown
if typeof(x) == "table" then
    if typeof(x.foo.bar) == "string" then
        local y = x.foo.bar
    end
end
