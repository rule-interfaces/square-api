public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkDeleteBookingCustomAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var values: [String: Square.BookingCustomAttributeDeleteResponse]?
        public var errors: [Square.Error]?

        public init(values: [String: Square.BookingCustomAttributeDeleteResponse]? = nil, errors: [Square.Error]? = nil) {
            self.values = values
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BookingCustomAttributeUpsertRequest: Hashable, Sendable, JSON.Coded {
        public var bookingId: String
        public var customAttribute: Square.CustomAttribute
        public var idempotencyKey: String?

        public init(bookingId: String, customAttribute: Square.CustomAttribute, idempotencyKey: String? = nil) {
            self.bookingId = bookingId
            self.customAttribute = customAttribute
            self.idempotencyKey = idempotencyKey
        }
    }
}
