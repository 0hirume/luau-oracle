
        type Alias = {
            a: number,
            b: string,
            c: boolean,
            d: nil,
            e: buffer,
            f: thread,
            g: (number, string) -> (boolean, nil),
        }

        type function use_alias()
            return Alias
        end

        local function ok(idx: use_alias<>): Alias return idx end
    