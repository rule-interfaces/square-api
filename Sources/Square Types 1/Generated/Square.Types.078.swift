public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BookingCustomAttributeDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var bookingId: String?
        public var errors: [Square.Error]?

        public init(bookingId: String? = nil, errors: [Square.Error]? = nil) {
            self.bookingId = bookingId
            self.errors = errors
        }
    }
}
