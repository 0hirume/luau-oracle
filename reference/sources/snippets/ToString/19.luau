
        function f() return f end
        local a: ((number) -> ()) & typeof(f)
    