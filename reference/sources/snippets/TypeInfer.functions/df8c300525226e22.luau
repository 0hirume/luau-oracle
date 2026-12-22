
        function fib(n, u)
            return (n or u) and (n < u and n + fib(n,u))
        end
    