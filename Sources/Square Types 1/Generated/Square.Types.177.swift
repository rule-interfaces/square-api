public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTeamMembersFilter: Hashable, Sendable, JSON.Coded {
        public var locationIds: [String]?
        public var status: Square.SearchTeamMembersFilter.Status?
        public var isOwner: Bool?

        public init(locationIds: [String]? = nil, status: Square.SearchTeamMembersFilter.Status? = nil, isOwner: Bool? = nil) {
            self.locationIds = locationIds
            self.status = status
            self.isOwner = isOwner
        }
    }
}

extension Square.SearchTeamMembersFilter.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Square.SearchTeamMembersFilter {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
