public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMerchantCustomAttributeDefinitionsResponse: Hashable, Sendable, JSON.Coded {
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
