public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveCustomerCustomAttributeResponse: Hashable, Sendable, JSON.Coded {
        public var customAttribute: Square.CustomAttribute?
        public var errors: [Square.Error]?

        public init(customAttribute: Square.CustomAttribute? = nil, errors: [Square.Error]? = nil) {
            self.customAttribute = customAttribute
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertCustomerCustomAttributeResponse: Hashable, Sendable, JSON.Coded {
        public var customAttribute: Square.CustomAttribute?
        public var errors: [Square.Error]?

        public init(customAttribute: Square.CustomAttribute? = nil, errors: [Square.Error]? = nil) {
            self.customAttribute = customAttribute
            self.errors = errors
        }
    }
}
