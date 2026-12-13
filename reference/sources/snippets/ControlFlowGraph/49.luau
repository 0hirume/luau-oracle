
        type Ok<T> = { ok: true, value: T }
        type Err<E> = { ok: false, error: E }
        type Result<T, E> = Ok<T> | Err<E>
        local t : Result<number, string>
        if t.ok then
            local a = t.value
            local _ = a
        else
            local b = t.error
            local _ = b
        end
    