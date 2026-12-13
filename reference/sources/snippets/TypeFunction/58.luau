
        type MyObject = {a: string}
        type MyObject2 = {a: string, b: number}

        local function edgeCase(param: MyObject)
            type unknownType = index<typeof(param), "b">
        end
    