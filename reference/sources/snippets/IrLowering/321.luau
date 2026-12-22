
--!optimize 2
local function f(c)
  for i = 1, 2 do
    assert(c, i, i .. i or zz, {["x"] = assert})
  end
end
