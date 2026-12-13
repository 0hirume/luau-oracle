
local open class Animal
    public species: string

    function __tostring(self)
        return "I am an animal."
    end

    function live(self)
        return "I am alive"
    end
end

local class Cat extends Animal
    public breed: string

    function __tostring(self): string
        return `{Animal.__tostring(self)} I am a {self.breed} cat.`
    end
end

print(Cat)

return { Animal = Animal, Cat = Cat }
    