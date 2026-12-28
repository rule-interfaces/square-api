public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftCardActivityAdjustDecrement: Hashable, Sendable, JSON.Coded {
        public var amountMoney: Square.Money
        public var reason: Square.GiftCardActivityAdjustDecrement.Reason

        public init(amountMoney: Square.Money, reason: Square.GiftCardActivityAdjustDecrement.Reason) {
            self.amountMoney = amountMoney
            self.reason = reason
        }
    }
}

extension Square.GiftCardActivityAdjustDecrement.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUSPICIOUS_ACTIVITY": .suspiciousActivity
            case "BALANCE_ACCIDENTALLY_INCREASED": .balanceAccidentallyIncreased
            case "SUPPORT_ISSUE": .supportIssue
            case "PURCHASE_WAS_REFUNDED": .purchaseWasRefunded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .suspiciousActivity: "SUSPICIOUS_ACTIVITY"
        case .balanceAccidentallyIncreased: "BALANCE_ACCIDENTALLY_INCREASED"
        case .supportIssue: "SUPPORT_ISSUE"
        case .purchaseWasRefunded: "PURCHASE_WAS_REFUNDED"
        case .other(let value): value
        }
    }
}

extension Square.GiftCardActivityAdjustDecrement {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suspiciousActivity
        case balanceAccidentallyIncreased
        case supportIssue
        case purchaseWasRefunded
        case other(String)
    }
}
