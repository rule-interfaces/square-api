public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyEventTypeFilter: Hashable, Sendable, JSON.Coded {
        public var types: [Square.LoyaltyEventTypeFilter.Types]

        public init(types: [Square.LoyaltyEventTypeFilter.Types]) {
            self.types = types
        }
    }
}

extension Square.LoyaltyEventTypeFilter.Types {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCUMULATE_POINTS": .accumulatePoints
            case "CREATE_REWARD": .createReward
            case "REDEEM_REWARD": .redeemReward
            case "DELETE_REWARD": .deleteReward
            case "ADJUST_POINTS": .adjustPoints
            case "EXPIRE_POINTS": .expirePoints
            case "OTHER": .other
            case "ACCUMULATE_PROMOTION_POINTS": .accumulatePromotionPoints
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accumulatePoints: "ACCUMULATE_POINTS"
        case .createReward: "CREATE_REWARD"
        case .redeemReward: "REDEEM_REWARD"
        case .deleteReward: "DELETE_REWARD"
        case .adjustPoints: "ADJUST_POINTS"
        case .expirePoints: "EXPIRE_POINTS"
        case .other: "OTHER"
        case .accumulatePromotionPoints: "ACCUMULATE_PROMOTION_POINTS"
        case .otherValue(let value): value
        }
    }
}

extension Square.LoyaltyEventTypeFilter {
    public enum Types: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accumulatePoints
        case createReward
        case redeemReward
        case deleteReward
        case adjustPoints
        case expirePoints
        case other
        case accumulatePromotionPoints
        case otherValue(String)
    }
}
