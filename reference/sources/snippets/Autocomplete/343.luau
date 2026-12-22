
        export type T = {
            prop: number
        }
        local function make(): MakeT
            return nil :: any
        end

        type MakeT = typeof(make()) & T

        local var: MakeT = nil :: any

        @1
    