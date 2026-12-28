public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BookingCustomAttributeUpsertResponse: Hashable, Sendable, JSON.Coded {
        public var bookingId: String?
        public var customAttribute: Square.CustomAttribute?
        public var errors: [Square.Error]?

        public init(bookingId: String? = nil, customAttribute: Square.CustomAttribute? = nil, errors: [Square.Error]? = nil) {
            self.bookingId = bookingId
            self.customAttribute = customAttribute
            self.errors = errors
        }
    }
}
