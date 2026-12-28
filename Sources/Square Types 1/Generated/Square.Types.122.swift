public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftCardActivityClearBalance: Hashable, Sendable, JSON.Coded {
        public var reason: Square.GiftCardActivityClearBalance.Reason

        public init(reason: Square.GiftCardActivityClearBalance.Reason) {
            self.reason = reason
        }
    }
}

extension Square.GiftCardActivityClearBalance.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUSPICIOUS_ACTIVITY": .suspiciousActivity
            case "REUSE_GIFTCARD": .reuseGiftcard
            case "UNKNOWN_REASON": .unknownReason
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .suspiciousActivity: "SUSPICIOUS_ACTIVITY"
        case .reuseGiftcard: "REUSE_GIFTCARD"
        case .unknownReason: "UNKNOWN_REASON"
        case .other(let value): value
        }
    }
}

extension Square.GiftCardActivityClearBalance {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suspiciousActivity
        case reuseGiftcard
        case unknownReason
        case other(String)
    }
}
