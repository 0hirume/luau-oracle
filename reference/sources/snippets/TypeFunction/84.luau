
        local Colours = {
            Red = 1,
            Blue = 2,
            Green = 3,
            Taupe = 4,
        }

        -- namespace mixup here, Colours isn't a type, it's a normal identifier
        export type Colour = keyof<Colours>
    