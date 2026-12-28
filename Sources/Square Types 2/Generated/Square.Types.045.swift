public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCustomerGroupsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var groups: [Square.CustomerGroup]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, groups: [Square.CustomerGroup]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.groups = groups
            self.cursor = cursor
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveCustomerGroupResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var group: Square.CustomerGroup?

        public init(errors: [Square.Error]? = nil, group: Square.CustomerGroup? = nil) {
            self.errors = errors
            self.group = group
        }
    }
}
