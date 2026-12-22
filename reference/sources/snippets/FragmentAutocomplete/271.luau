--!strict
type function test(ty: type)
    return types.unionof(types.singleton("test"), types.singleton("test2"))
end

local a: test<number> = "@1"
