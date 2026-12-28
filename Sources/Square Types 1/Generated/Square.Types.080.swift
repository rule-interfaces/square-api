public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMemberBookingProfile: Hashable, Sendable, JSON.Coded {
        public var teamMemberId: String?
        public var description: String?
        public var displayName: String?
        public var isBookable: Bool?
        public var profileImageUrl: String?

        public init(teamMemberId: String? = nil, description: String? = nil, displayName: String? = nil, isBookable: Bool? = nil, profileImageUrl: String? = nil) {
            self.teamMemberId = teamMemberId
            self.description = description
            self.displayName = displayName
            self.isBookable = isBookable
            self.profileImageUrl = profileImageUrl
        }
    }
}
