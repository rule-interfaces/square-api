public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLocationBookingProfilesResponse: Hashable, Sendable, JSON.Coded {
        public var locationBookingProfiles: [Square.LocationBookingProfile]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(locationBookingProfiles: [Square.LocationBookingProfile]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.locationBookingProfiles = locationBookingProfiles
            self.cursor = cursor
            self.errors = errors
        }
    }
}
