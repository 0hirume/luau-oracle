
local function read2(buf: buffer, offset: number)
    return buffer.readvectorf32x2(buf, offset)
end

local function read3(buf: buffer, offset: number)
    return buffer.readvectorf32x3(buf, offset)
end

local function write2(buf: buffer, offset: number, value: vector)
    buffer.writevectorf32x2(buf, offset, value)
end

local function write3(buf: buffer, offset: number, value: vector)
    buffer.writevectorf32x3(buf, offset, value)
end
