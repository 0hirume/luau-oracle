
        local mygame = {}

        local char = (nil :: any) :: {
            Humanoid: {
                Animator: number
            }
        } & typeof(mygame.interesting)

        char.Humanoid.@1
    