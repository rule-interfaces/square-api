public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveBookingCustomAttributeDefinitionResponse: Hashable, Sendable, JSON.Coded {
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
    public struct UpdateBookingCustomAttributeDefinitionResponse: Hashable, Sendable, JSON.Coded {
        public var customAttributeDefinition: Square.CustomAttributeDefinition?
        public var errors: [Square.Error]?

        public init(customAttributeDefinition: Square.CustomAttributeDefinition? = nil, errors: [Square.Error]? = nil) {
            self.customAttributeDefinition = customAttributeDefinition
            self.errors = errors
        }
    }
}
