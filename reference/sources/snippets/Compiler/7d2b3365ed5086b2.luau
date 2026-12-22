
local t = { a = 1 }
while local u = t do
    u.a = 2
    break
end
return t.a
