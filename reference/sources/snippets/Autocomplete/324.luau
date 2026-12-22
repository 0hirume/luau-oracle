
        local A = require(game.A)
        export class Other
            public otherShown: number
            private _otherSecret: number

            function inspect(self)
                local thing: A.Thing = A.Thing { shown = 0 }
                local a = thing.@1;
                local b = self.@2;
            end
        end
    