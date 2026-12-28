public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftCardActivityRedeem: Hashable, Sendable, JSON.Coded {
        public var amountMoney: Square.Money
        public var paymentId: String?
        public var referenceId: String?
        public var status: Square.GiftCardActivityRedeem.Status?

        public init(amountMoney: Square.Money, paymentId: String? = nil, referenceId: String? = nil, status: Square.GiftCardActivityRedeem.Status? = nil) {
            self.amountMoney = amountMoney
            self.paymentId = paymentId
            self.referenceId = referenceId
            self.status = status
        }
    }
}

extension Square.GiftCardActivityRedeem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "COMPLETED": .completed
            case "CANCELED": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .completed: "COMPLETED"
        case .canceled: "CANCELED"
        case .other(let value): value
        }
    }
}

extension Square.GiftCardActivityRedeem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case canceled
        case other(String)
    }
}
