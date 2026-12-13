
        local function inlinee(a)
            local p, q, r, s, t = os.clock()
        end

        local function caller(x)
            inlinee(x)
        end
    