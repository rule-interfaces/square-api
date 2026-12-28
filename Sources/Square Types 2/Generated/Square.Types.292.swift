public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payout: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var locationId: String
        public var status: Square.Payout.Status?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var amountMoney: Square.Money?
        public var destination: Square.Destination?
        public var version: Int64?
        public var type: Square.Payout.TypeValue?
        public var payoutFee: [Square.PayoutFee]?
        public var arrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var endToEndId: String?

        public init(
            id: String,
            locationId: String,
            status: Square.Payout.Status? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            amountMoney: Square.Money? = nil,
            destination: Square.Destination? = nil,
            version: Int64? = nil,
            type: Square.Payout.TypeValue? = nil,
            payoutFee: [Square.PayoutFee]? = nil,
            arrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endToEndId: String? = nil
        ) {
            self.id = id
            self.locationId = locationId
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.amountMoney = amountMoney
            self.destination = destination
            self.version = version
            self.type = type
            self.payoutFee = payoutFee
            self.arrivalDate = arrivalDate
            self.endToEndId = endToEndId
        }
    }
}

extension Square.Payout.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SENT": .sent
            case "FAILED": .failed
            case "PAID": .paid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sent: "SENT"
        case .failed: "FAILED"
        case .paid: "PAID"
        case .other(let value): value
        }
    }
}

extension Square.Payout.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BATCH": .batch
            case "SIMPLE": .simple
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .batch: "BATCH"
        case .simple: "SIMPLE"
        case .other(let value): value
        }
    }
}

extension Square.Payout {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sent
        case failed
        case paid
        case other(String)
    }
}

extension Square.Payout {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case batch
        case simple
        case other(String)
    }
}
