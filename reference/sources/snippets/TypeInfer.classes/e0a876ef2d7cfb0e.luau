
        local A = require(game.A)

        local x : unknown = (A.Point { x = 0 } ) :: any
        if class.isa(x, A.notAPoint) then
            local y = x
        end
    