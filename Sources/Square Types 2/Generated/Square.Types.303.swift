public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentFilter: Hashable, Sendable, JSON.Coded {
        public var serviceVariationId: String
        public var teamMemberIdFilter: Square.FilterValue?

        public init(serviceVariationId: String, teamMemberIdFilter: Square.FilterValue? = nil) {
            self.serviceVariationId = serviceVariationId
            self.teamMemberIdFilter = teamMemberIdFilter
        }
    }
}
