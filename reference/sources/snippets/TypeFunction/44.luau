
        local PlayerData = {}

        type Keys = index<typeof(PlayerData), true>

        local function UpdateData(key: Keys)
            PlayerData[key] = 4
        end
    