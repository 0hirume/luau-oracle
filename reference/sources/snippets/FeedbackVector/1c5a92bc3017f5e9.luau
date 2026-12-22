
        local function withRequire() require("mod") return 1 end
        local function noRequire() return 1 end
        withRequire()
        noRequire()
    