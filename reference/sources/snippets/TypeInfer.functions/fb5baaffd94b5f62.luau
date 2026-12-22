
function f(a: (...number) -> number) return a(1, 2) end
f(function(a, b) return a + b end)
    