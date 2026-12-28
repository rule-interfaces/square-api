public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BookingCreatorDetails: Hashable, Sendable, JSON.Coded {
        public var creatorType: Square.BookingCreatorDetails.CreatorType?
        public var teamMemberId: String?
        public var customerId: String?

        public init(creatorType: Square.BookingCreatorDetails.CreatorType? = nil, teamMemberId: String? = nil, customerId: String? = nil) {
            self.creatorType = creatorType
            self.teamMemberId = teamMemberId
            self.customerId = customerId
        }
    }
}

extension Square.BookingCreatorDetails.CreatorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TEAM_MEMBER": .teamMember
            case "CUSTOMER": .customer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .teamMember: "TEAM_MEMBER"
        case .customer: "CUSTOMER"
        case .other(let value): value
        }
    }
}

extension Square.BookingCreatorDetails {
    public enum CreatorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case teamMember
        case customer
        case other(String)
    }
}
