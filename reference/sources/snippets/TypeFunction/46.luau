
        local PlayerData = {
            Coins = 0,
            Level = 1,
            Exp = 0,
            MapExp = 100,
        }

        type Keys = index<typeof(PlayerData), true>

        local function UpdateData(key: Keys, value)
            PlayerData[key] = value
        end

        UpdateData("Coins", 2)
    