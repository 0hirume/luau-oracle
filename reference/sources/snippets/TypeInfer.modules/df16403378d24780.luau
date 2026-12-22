
        --!strict
        type Callback = (number) -> string
        export local handler: Callback = function(n) return tostring(n) end
    