public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftCardActivityDeactivate: Hashable, Sendable, JSON.Coded {
        public var reason: Square.GiftCardActivityDeactivate.Reason

        public init(reason: Square.GiftCardActivityDeactivate.Reason) {
            self.reason = reason
        }
    }
}

extension Square.GiftCardActivityDeactivate.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUSPICIOUS_ACTIVITY": .suspiciousActivity
            case "UNKNOWN_REASON": .unknownReason
            case "CHARGEBACK_DEACTIVATE": .chargebackDeactivate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .suspiciousActivity: "SUSPICIOUS_ACTIVITY"
        case .unknownReason: "UNKNOWN_REASON"
        case .chargebackDeactivate: "CHARGEBACK_DEACTIVATE"
        case .other(let value): value
        }
    }
}

extension Square.GiftCardActivityDeactivate {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suspiciousActivity
        case unknownReason
        case chargebackDeactivate
        case other(String)
    }
}
