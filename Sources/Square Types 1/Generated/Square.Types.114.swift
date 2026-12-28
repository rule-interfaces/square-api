public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Employee: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var firstName: String?
        public var lastName: String?
        public var email: String?
        public var phoneNumber: String?
        public var locationIds: [String]?
        public var status: Square.Employee.Status?
        public var isOwner: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            email: String? = nil,
            phoneNumber: String? = nil,
            locationIds: [String]? = nil,
            status: Square.Employee.Status? = nil,
            isOwner: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.phoneNumber = phoneNumber
            self.locationIds = locationIds
            self.status = status
            self.isOwner = isOwner
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Square.Employee.Status {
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

extension Square.Employee {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
