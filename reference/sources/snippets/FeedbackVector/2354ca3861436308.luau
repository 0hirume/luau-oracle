
        local function g() return 1 end
        local function f() return g() + 1 end
        f()
        f()
    