
local function foo(b: buffer, offset: number, val)
    return buffer.writeu32(b, offset, val, 0) -- unused extra argument
end
