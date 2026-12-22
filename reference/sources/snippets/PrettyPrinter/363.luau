
export local f, g

function f()
    return g()
end

function g()
    return 42
end
    