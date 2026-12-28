public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchAvailabilityResponse: Hashable, Sendable, JSON.Coded {
        public var availabilities: [Square.Availability]?
        public var errors: [Square.Error]?

        public init(availabilities: [Square.Availability]? = nil, errors: [Square.Error]? = nil) {
            self.availabilities = availabilities
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkRetrieveBookingsResponse: Hashable, Sendable, JSON.Coded {
        public var bookings: [String: Square.RetrieveBookingResponse]?
        public var errors: [Square.Error]?

        public init(bookings: [String: Square.RetrieveBookingResponse]? = nil, errors: [Square.Error]? = nil) {
            self.bookings = bookings
            self.errors = errors
        }
    }
}
