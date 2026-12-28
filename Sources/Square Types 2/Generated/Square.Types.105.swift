public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLocationsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var locations: [Square.Location]?

        public init(errors: [Square.Error]? = nil, locations: [Square.Location]? = nil) {
            self.errors = errors
            self.locations = locations
        }
    }
}
