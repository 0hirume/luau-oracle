
        declare extern type Foo with
            function bar(self, x: string): number
        end

        declare Foo: {
            new: () -> Foo
        }
    