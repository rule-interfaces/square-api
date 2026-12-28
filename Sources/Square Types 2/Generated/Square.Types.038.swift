public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUpdateCustomersResponse: Hashable, Sendable, JSON.Coded {
        public var responses: [String: Square.UpdateCustomerResponse]?
        public var errors: [Square.Error]?

        public init(responses: [String: Square.UpdateCustomerResponse]? = nil, errors: [Square.Error]? = nil) {
            self.responses = responses
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCustomerCustomAttributeDefinitionsResponse: Hashable, Sendable, JSON.Coded {
        public var customAttributeDefinitions: [Square.CustomAttributeDefinition]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(customAttributeDefinitions: [Square.CustomAttributeDefinition]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.customAttributeDefinitions = customAttributeDefinitions
            self.cursor = cursor
            self.errors = errors
        }
    }
}
