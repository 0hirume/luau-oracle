
        local A = require(game.A)
        local B = require(game.B)
        local x = B.wrap({name = "hi", value = 1})
        local y = A.make({name = "lo", value = 2})
        return {x, y}
    