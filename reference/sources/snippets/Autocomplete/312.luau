
        declare extern type MyClass with
            function foo(self, val: string): ()
            @deprecated
            function foo(self, val: number): ()
        end
    