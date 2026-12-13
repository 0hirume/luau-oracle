
        declare extern type Foo with
            function bar(self, x: string): number
        end

        declare extern type Bar extends Foo with
            function notbar(self, x: string): number
        end
    