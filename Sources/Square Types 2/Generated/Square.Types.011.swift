public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUpsertBookingCustomAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var values: [String: Square.BookingCustomAttributeUpsertResponse]?
        public var errors: [Square.Error]?

        public init(values: [String: Square.BookingCustomAttributeUpsertResponse]? = nil, errors: [Square.Error]? = nil) {
            self.values = values
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBookingCustomAttributesResponse: Hashable, Sendable, JSON.Coded {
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
