
local function foo(buf: buffer, n: number, x, y, z, w)
    n = 0

    buffer.writeu8(buf, n, x + y + z + w)
    buffer.writeu8(buf, n - 4, 0)
end
