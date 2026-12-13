
        --!strict
        local Modules = game:GetService('Gui').Modules
        local View = require(Modules.A)
        local function createElement<P>(component: (P) -> any, props: P?): any
            return nil
        end
        local _x = createElement(View, { tag = "hello" })
    