public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BookingCustomAttributeDeleteRequest: Hashable, Sendable, JSON.Coded {
        public var bookingId: String
        public var key: String

        public init(bookingId: String, key: String) {
            self.bookingId = bookingId
            self.key = key
        }
    }
}
