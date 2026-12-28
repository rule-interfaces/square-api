public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLocationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var location: Square.Location?

        @inline(never)
        public init(errors: [Square.Error]? = nil, location: Square.Location? = nil) {
            self.errors = errors
            self.location = location
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveLocationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var location: Square.Location?

        @inline(never)
        public init(errors: [Square.Error]? = nil, location: Square.Location? = nil) {
            self.errors = errors
            self.location = location
        }
    }
}
