
        open class Animal
            function speak(self): string
                return "hi"
            end

            function __init(self) end
        end

        class Dog extends Animal
            function __init(self) end
        end

        local d = Dog()
        local s = d:speak()
    