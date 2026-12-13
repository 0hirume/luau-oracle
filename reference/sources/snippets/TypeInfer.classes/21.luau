
        local A = require(game.A)

        local x : unknown = (A.Point { x = 0 } ) :: any
        if class.isinstance(x, A.notAPoint) then
            local y = x
        end
    