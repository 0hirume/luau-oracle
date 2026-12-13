
function fn(...)
    local p1, p2 = ...
    for i = 1, 100000 do
        p1 += 1
    end
    return {
        p1*1, p2+1, p1*2, p2+2, p1*3, p2+3, p1*4, p2+4, p1*5, p2+5,
        p1*6, p2+6, p1*7, p2+7, p1*8, p2+8, p1*9, p2+9, p1*10, p2+10,
    }
end
assert(fn(0, 2)[1] == 100000)
