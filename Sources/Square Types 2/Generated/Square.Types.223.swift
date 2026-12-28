public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vendor: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var address: Square.Address?
        public var contacts: [Square.VendorContact]?
        public var accountNumber: String?
        public var note: String?
        public var version: Int64?
        public var status: Square.Vendor.Status?

        public init(
            id: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            address: Square.Address? = nil,
            contacts: [Square.VendorContact]? = nil,
            accountNumber: String? = nil,
            note: String? = nil,
            version: Int64? = nil,
            status: Square.Vendor.Status? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.name = name
            self.address = address
            self.contacts = contacts
            self.accountNumber = accountNumber
            self.note = note
            self.version = version
            self.status = status
        }
    }
}

extension Square.Vendor.Status {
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

extension Square.Vendor {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
