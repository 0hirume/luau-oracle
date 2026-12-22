
local function foo()
    local class Animal
        public species: string
        function live(self)
            return 1
        end
        private function _hidden(self)
            return 2
        end
    end
    local class Cat extends Animal
    end
    return Cat
end
