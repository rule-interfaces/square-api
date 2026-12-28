public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMember: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var referenceId: String?
        public var isOwner: Bool?
        public var status: Square.TeamMember.Status?
        public var givenName: String?
        public var familyName: String?
        public var emailAddress: String?
        public var phoneNumber: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var assignedLocations: Square.TeamMemberAssignedLocations?
        public var wageSetting: Square.WageSetting?

        public init(
            id: String? = nil,
            referenceId: String? = nil,
            isOwner: Bool? = nil,
            status: Square.TeamMember.Status? = nil,
            givenName: String? = nil,
            familyName: String? = nil,
            emailAddress: String? = nil,
            phoneNumber: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            assignedLocations: Square.TeamMemberAssignedLocations? = nil,
            wageSetting: Square.WageSetting? = nil
        ) {
            self.id = id
            self.referenceId = referenceId
            self.isOwner = isOwner
            self.status = status
            self.givenName = givenName
            self.familyName = familyName
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.assignedLocations = assignedLocations
            self.wageSetting = wageSetting
        }
    }
}

extension Square.TeamMember.Status {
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

extension Square.TeamMember {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
