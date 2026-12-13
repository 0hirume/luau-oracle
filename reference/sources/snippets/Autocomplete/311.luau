
        declare extern type MyClass with
            @deprecated
            function foo(self, val: string): ()
            @deprecated
            function foo(self, val: number): ()
        end
    