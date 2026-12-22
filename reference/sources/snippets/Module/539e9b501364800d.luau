
        --!nonstrict
        local a = {}
        function a:foo(x: number)
            return -x;
        end
        return a;
    