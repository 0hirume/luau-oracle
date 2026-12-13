
        local function g() return 1 end
        local function f(h) return h() + 1 end
        f(g)
        f(g)
    