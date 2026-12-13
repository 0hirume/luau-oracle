
        class I
            function m(self): I
                return self
            end
        end

        local i = I{}
        local i2 = i:m()
    