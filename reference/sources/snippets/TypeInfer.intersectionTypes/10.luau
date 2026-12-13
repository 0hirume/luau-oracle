
        type A={a:number}
        type B={b:string}

        local function f(t: A & B): A&B
            return t
        end
    