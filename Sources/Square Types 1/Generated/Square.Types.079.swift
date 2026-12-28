public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocationBookingProfile: Hashable, Sendable, JSON.Coded {
        public var locationId: String?
        public var bookingSiteUrl: String?
        public var onlineBookingEnabled: Bool?

        public init(locationId: String? = nil, bookingSiteUrl: String? = nil, onlineBookingEnabled: Bool? = nil) {
            self.locationId = locationId
            self.bookingSiteUrl = bookingSiteUrl
            self.onlineBookingEnabled = onlineBookingEnabled
        }
    }
}
