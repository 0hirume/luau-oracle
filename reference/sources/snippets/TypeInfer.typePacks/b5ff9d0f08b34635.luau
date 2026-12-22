
        function foo(...: string): number
            return 1
        end

        function bar(...: number): number
            return foo(...)
        end
    