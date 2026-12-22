
        local deprecatedNumber = @deprecated function(value: number): number
            return value
        end
        local deprecatedString = @deprecated function(value: string): string
            return value
        end
        local deprecatedBoolean = @deprecated function(value: boolean): boolean
            return value
        end
        local deprecatedThread = @deprecated function(value: thread): thread
            return value
        end
        local deprecatedTable = @deprecated function(value: {}): {}
            return value
        end
        local deprecatedNil = @deprecated function(value: nil): nil
            return value
        end

        type UnionOfIntersections =
            (typeof(deprecatedNumber) & typeof(deprecatedString) & typeof(deprecatedBoolean)) |
            (typeof(deprecatedBoolean) & typeof(deprecatedThread)) |
            (typeof(deprecatedTable) & typeof(deprecatedNil))
        local unionContainer: { foo: UnionOfIntersections } = nil :: any
        local _ = unionContainer.foo

        type IntersectionOfUnions =
            (typeof(deprecatedNumber) | typeof(deprecatedString) | typeof(deprecatedBoolean)) &
            (typeof(deprecatedBoolean) | typeof(deprecatedThread)) &
            (typeof(deprecatedTable) | typeof(deprecatedNil))
        local intersectionContainer: { foo: IntersectionOfUnions } = nil :: any
        local _ = intersectionContainer.foo
    