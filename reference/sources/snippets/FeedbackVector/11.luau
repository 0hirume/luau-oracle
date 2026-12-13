
        @noinline
        local function blocked(x) return x + 1 end
        local function allowed(x) return x + 1 end
        return blocked, allowed
    