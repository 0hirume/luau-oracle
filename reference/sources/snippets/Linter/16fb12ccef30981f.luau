
function ungrouped()
    error("message")
    print("unreachable")
end

function grouped()
    (error)("message")
    print("unreachable")
end

return ungrouped, grouped
