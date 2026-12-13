
        local function ToggleButton<T>(Table: T, Key: keyof<T>)
            -- don't need to do anything here.
        end

        local tbl: { Changed: bool, RemoveTag: bool } = nil :: any

        ToggleButton(tbl, "@1")
    