
        type function pass(arg)
            return arg
        end

        type Complex = {
            a: number,
            b: string,
            c: boolean,
            d: nil,
            e: buffer,
            f: thread,
            g: (number, string) -> (boolean, nil),
        }

        local function ok(idx: pass<Complex>): Complex return idx end
    