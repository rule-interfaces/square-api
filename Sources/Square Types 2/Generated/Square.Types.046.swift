public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCustomerGroupResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var group: Square.CustomerGroup?

        public init(errors: [Square.Error]? = nil, group: Square.CustomerGroup? = nil) {
            self.errors = errors
            self.group = group
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveGroupFromCustomerResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?

        public init(errors: [Square.Error]? = nil) {
            self.errors = errors
        }
    }
}
