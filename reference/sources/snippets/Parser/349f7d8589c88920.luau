
        for _, v in t do
            try f(v) catch e then continue end
        end
        while true do
            try break catch e then continue end
        end
    