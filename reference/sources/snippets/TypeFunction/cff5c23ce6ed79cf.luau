
        local PlayerData = {}

        type Keys = index<typeof(PlayerData), number>

        local function UpdateData(key: Keys)
            PlayerData[key] = 4
        end
    