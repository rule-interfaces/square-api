public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBookingResponse: Hashable, Sendable, JSON.Coded {
        public var booking: Square.Booking?
        public var errors: [Square.Error]?

        public init(booking: Square.Booking? = nil, errors: [Square.Error]? = nil) {
            self.booking = booking
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveBookingResponse: Hashable, Sendable, JSON.Coded {
        public var booking: Square.Booking?
        public var errors: [Square.Error]?

        public init(booking: Square.Booking? = nil, errors: [Square.Error]? = nil) {
            self.booking = booking
            self.errors = errors
        }
    }
}
