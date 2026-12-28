public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyPromotionTriggerLimit: Hashable, Sendable, JSON.Coded {
        public var times: Int64
        public var interval: Square.LoyaltyPromotionTriggerLimit.Interval?

        public init(times: Int64, interval: Square.LoyaltyPromotionTriggerLimit.Interval? = nil) {
            self.times = times
            self.interval = interval
        }
    }
}

extension Square.LoyaltyPromotionTriggerLimit.Interval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_TIME": .allTime
            case "DAY": .day
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allTime: "ALL_TIME"
        case .day: "DAY"
        case .other(let value): value
        }
    }
}

extension Square.LoyaltyPromotionTriggerLimit {
    public enum Interval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allTime
        case day
        case other(String)
    }
}
