
        type function copy_complex(arg)
            local t = types.newtable()
            t:setproperty(types.singleton("a"), types.number)
            t:setproperty(types.singleton("b"), types.string)
            t:setproperty(types.singleton("c"), types.boolean)
            t:setproperty(types.singleton("d"), types.buffer)
            t:setproperty(types.singleton("e"), types.thread)
            t:setproperty(types.singleton("f"), types.newtable())
            t:setproperty(types.singleton("g"), types.newfunction())
            local c = types.copy(t)
            return c
        end

        local function ok(idx: copy_complex<number>): number return idx end
    