public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveMerchantCustomAttributeDefinitionResponse: Hashable, Sendable, JSON.Coded {
        public var customAttributeDefinition: Square.CustomAttributeDefinition?
        public var errors: [Square.Error]?

        public init(customAttributeDefinition: Square.CustomAttributeDefinition? = nil, errors: [Square.Error]? = nil) {
            self.customAttributeDefinition = customAttributeDefinition
            self.errors = errors
        }
    }
}
