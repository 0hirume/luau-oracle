
        type F = ((() -> number)?) -> F?
        local function f(p) return f end
        local g: F = f
    