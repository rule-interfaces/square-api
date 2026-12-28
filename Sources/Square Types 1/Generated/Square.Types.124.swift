public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftCardActivityAdjustIncrement: Hashable, Sendable, JSON.Coded {
        public var amountMoney: Square.Money
        public var reason: Square.GiftCardActivityAdjustIncrement.Reason

        public init(amountMoney: Square.Money, reason: Square.GiftCardActivityAdjustIncrement.Reason) {
            self.amountMoney = amountMoney
            self.reason = reason
        }
    }
}

extension Square.GiftCardActivityAdjustIncrement.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLIMENTARY": .complimentary
            case "SUPPORT_ISSUE": .supportIssue
            case "TRANSACTION_VOIDED": .transactionVoided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complimentary: "COMPLIMENTARY"
        case .supportIssue: "SUPPORT_ISSUE"
        case .transactionVoided: "TRANSACTION_VOIDED"
        case .other(let value): value
        }
    }
}

extension Square.GiftCardActivityAdjustIncrement {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complimentary
        case supportIssue
        case transactionVoided
        case other(String)
    }
}
