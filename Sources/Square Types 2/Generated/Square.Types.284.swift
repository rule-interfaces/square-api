public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refund: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var locationId: String
        public var reason: String
        public var amountMoney: Square.Money
        public var status: Square.Refund.Status
        public var transactionId: String?
        public var tenderId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var processingFeeMoney: Square.Money?
        public var additionalRecipients: [Square.AdditionalRecipient]?

        public init(
            id: String,
            locationId: String,
            reason: String,
            amountMoney: Square.Money,
            status: Square.Refund.Status,
            transactionId: String? = nil,
            tenderId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            processingFeeMoney: Square.Money? = nil,
            additionalRecipients: [Square.AdditionalRecipient]? = nil
        ) {
            self.id = id
            self.locationId = locationId
            self.reason = reason
            self.amountMoney = amountMoney
            self.status = status
            self.transactionId = transactionId
            self.tenderId = tenderId
            self.createdAt = createdAt
            self.processingFeeMoney = processingFeeMoney
            self.additionalRecipients = additionalRecipients
        }
    }
}

extension Square.Refund.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "APPROVED": .approved
            case "REJECTED": .rejected
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .approved: "APPROVED"
        case .rejected: "REJECTED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Square.Refund {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case rejected
        case failed
        case other(String)
    }
}
