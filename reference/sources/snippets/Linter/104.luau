
declare extern type Foo with
   @deprecated
   function bar(self, value: number) : number
end

declare Foo: {
   new: () -> Foo
}
