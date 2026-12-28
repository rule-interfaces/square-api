public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveBusinessBookingProfileResponse: Hashable, Sendable, JSON.Coded {
        public var businessBookingProfile: Square.BusinessBookingProfile?
        public var errors: [Square.Error]?

        public init(businessBookingProfile: Square.BusinessBookingProfile? = nil, errors: [Square.Error]? = nil) {
            self.businessBookingProfile = businessBookingProfile
            self.errors = errors
        }
    }
}
