
        function foo(o)
            if o.prop then
                return o
            else
                return {prop=false}
            end
        end
    