
        local A = require(game.A)
        local function wrap(p: A.Props): A.Props
            return A.make(p)
        end
        return {wrap = wrap}
    