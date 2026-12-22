
        class Outer
            public outerValue: number
            private _outerValue: number

            function makeInner(self)
                local outer = self

                local class Inner
                    public innerValue: string
                    private _innerValue: string

                    function inspect(self, peer: Inner, outerPeer: Outer)
                        local a = self.@1;
                        local b = peer.@2;
                        local c = outer.@3;
                        local d = outerPeer.@4;
                    end
                end

                return Inner
            end
        end
    