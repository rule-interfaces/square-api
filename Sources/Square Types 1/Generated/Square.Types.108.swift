public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Channel: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var merchantId: String?
        public var name: String?
        public var version: Int64?
        public var reference: Square.Reference?
        public var status: Square.Channel.Status?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            merchantId: String? = nil,
            name: String? = nil,
            version: Int64? = nil,
            reference: Square.Reference? = nil,
            status: Square.Channel.Status? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.merchantId = merchantId
            self.name = name
            self.version = version
            self.reference = reference
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Square.Channel.Status {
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

extension Square.Channel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
