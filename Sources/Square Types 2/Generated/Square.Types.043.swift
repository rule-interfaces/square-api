public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCustomerCustomAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var customAttributes: [Square.CustomAttribute]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(customAttributes: [Square.CustomAttribute]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.customAttributes = customAttributes
            self.cursor = cursor
            self.errors = errors
        }
    }
}
