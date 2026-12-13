
type WorkerImpl<T..., R...> = {
    destroy: (self: Worker<T..., R...>) -> boolean
}

type WorkerProps = { id: number }

export type Worker<T..., R...> = typeof(setmetatable({} :: WorkerProps, {} :: WorkerImpl<T..., R...>))

return {}
    