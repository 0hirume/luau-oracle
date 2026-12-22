
        local a = {}
        a.x = 99

        function a:method()
            return self.y
        end
        a:method()
    