
local function foo(buf: buffer, a: number, b: number, p: number, q: number)
    local s = a * b
    local v1 = buffer.readi32(buf, p)
    local v2 = buffer.readi32(buf, q)
    s = v1 + v2
    return s
end
