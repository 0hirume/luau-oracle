
local reentered = false
local releasedAtEntry = -1
local releasedDuringBuild = -1
local function read() return Lib.value end
_G.Lib = setmetatable({}, { __index = function()
  if not reentered then
    reentered = true
    releasedAtEntry = releasesSoFar()
    local value = read()
    releasedDuringBuild = releasesSoFar()
    return value
  end
  return 7
end })
local value = read()
return value, reentered, releasedAtEntry, releasedDuringBuild
