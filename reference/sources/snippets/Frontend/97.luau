
        export type Props = { name: string, value: number, label: string? }
        local function make(p: Props): Props
            return p
        end
        return {make = make}
    