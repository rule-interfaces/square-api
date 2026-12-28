public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppointmentSegment: Hashable, Sendable, JSON.Coded {
        public var teamMemberId: String
        public var durationMinutes: Int64?
        public var serviceVariationId: String?
        public var serviceVariationVersion: Int64?
        public var intermissionMinutes: Int64?
        public var anyTeamMember: Bool?
        public var resourceIds: [String]?

        public init(
            teamMemberId: String,
            durationMinutes: Int64? = nil,
            serviceVariationId: String? = nil,
            serviceVariationVersion: Int64? = nil,
            intermissionMinutes: Int64? = nil,
            anyTeamMember: Bool? = nil,
            resourceIds: [String]? = nil
        ) {
            self.teamMemberId = teamMemberId
            self.durationMinutes = durationMinutes
            self.serviceVariationId = serviceVariationId
            self.serviceVariationVersion = serviceVariationVersion
            self.intermissionMinutes = intermissionMinutes
            self.anyTeamMember = anyTeamMember
            self.resourceIds = resourceIds
        }
    }
}
