public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMemberAssignedLocations: Hashable, Sendable, JSON.Coded {
        public var assignmentType: Square.TeamMemberAssignedLocations.AssignmentType?
        public var locationIds: [String]?

        public init(assignmentType: Square.TeamMemberAssignedLocations.AssignmentType? = nil, locationIds: [String]? = nil) {
            self.assignmentType = assignmentType
            self.locationIds = locationIds
        }
    }
}

extension Square.TeamMemberAssignedLocations.AssignmentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_CURRENT_AND_FUTURE_LOCATIONS": .allCurrentAndFutureLocations
            case "EXPLICIT_LOCATIONS": .explicitLocations
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allCurrentAndFutureLocations: "ALL_CURRENT_AND_FUTURE_LOCATIONS"
        case .explicitLocations: "EXPLICIT_LOCATIONS"
        case .other(let value): value
        }
    }
}

extension Square.TeamMemberAssignedLocations {
    public enum AssignmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allCurrentAndFutureLocations
        case explicitLocations
        case other(String)
    }
}
