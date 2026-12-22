--!strict
class Outer
    public outerValue: number
    private _outerValue: number

    function makeInner(self)
        local outer = self

        local class Inner
            public innerValue: string
            private _innerValue: string

            function inspect(self, peer: Inner, outerPeer: Outer)



            
            end
        end

        return Inner
    end
end
