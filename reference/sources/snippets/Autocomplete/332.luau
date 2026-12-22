
        local foo = {
            Element1 = "Value1",
            Element2 = "Value2",
        }
        local function bar<T>(key: keyof<typeof(foo)>&T) end
        bar("@1")
    