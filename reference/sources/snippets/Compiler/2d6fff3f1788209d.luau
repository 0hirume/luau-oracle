
local t = { a = 1 }
if local u = t then
    u.a = 2
end
return t.a
