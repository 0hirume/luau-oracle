
        local Container = {}

        export type Container<K, V> = {[K]: V} & typeof(Container)

        Container.__index = function<K, V>(self: Container<K, V>, index: any)
            if rawget(Container, index) then
            end
            error(("Invalid index %q."):format(tostring(index)), 2)
        end


        function Container.new<K, V>(initialValues: {[K]: V}?): Container<K, V>
            local self: Container<K, V> = setmetatable({}, Container) :: any
            if initialValues then
                for key, value in initialValues do
                    rawset(self, key, value)
                end
            end
            return self :: any
        end

        function Container.Set<K, V>(self: Container<K, V>, key: K, value: V)
            rawset(self, key, value)
        end

        return Container
    