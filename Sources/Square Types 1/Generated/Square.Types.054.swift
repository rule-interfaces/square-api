public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrderCustomAttributeDefinitionResponse: Hashable, Sendable, JSON.Coded {
        public var customAttributeDefinition: Square.CustomAttributeDefinition?
        public var errors: [Square.Error]?

        public init(customAttributeDefinition: Square.CustomAttributeDefinition? = nil, errors: [Square.Error]? = nil) {
            self.customAttributeDefinition = customAttributeDefinition
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteOrderCustomAttributeDefinitionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?

        public init(errors: [Square.Error]? = nil) {
            self.errors = errors
        }
    }
}
