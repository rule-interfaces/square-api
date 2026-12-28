public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyEvent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Square.LoyaltyEvent.TypeValue
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var loyaltyAccountId: String
        public var source: Square.LoyaltyEvent.Source
        public var accumulatePoints: Square.LoyaltyEventAccumulatePoints?
        public var createReward: Square.LoyaltyEventCreateReward?
        public var redeemReward: Square.LoyaltyEventRedeemReward?
        public var deleteReward: Square.LoyaltyEventDeleteReward?
        public var adjustPoints: Square.LoyaltyEventAdjustPoints?
        public var locationId: String?
        public var expirePoints: Square.LoyaltyEventExpirePoints?
        public var otherEvent: Square.LoyaltyEventOther?
        public var accumulatePromotionPoints: Square.LoyaltyEventAccumulatePromotionPoints?

        public init(
            id: String,
            type: Square.LoyaltyEvent.TypeValue,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            loyaltyAccountId: String,
            source: Square.LoyaltyEvent.Source,
            accumulatePoints: Square.LoyaltyEventAccumulatePoints? = nil,
            createReward: Square.LoyaltyEventCreateReward? = nil,
            redeemReward: Square.LoyaltyEventRedeemReward? = nil,
            deleteReward: Square.LoyaltyEventDeleteReward? = nil,
            adjustPoints: Square.LoyaltyEventAdjustPoints? = nil,
            locationId: String? = nil,
            expirePoints: Square.LoyaltyEventExpirePoints? = nil,
            otherEvent: Square.LoyaltyEventOther? = nil,
            accumulatePromotionPoints: Square.LoyaltyEventAccumulatePromotionPoints? = nil
        ) {
            self.id = id
            self.type = type
            self.createdAt = createdAt
            self.loyaltyAccountId = loyaltyAccountId
            self.source = source
            self.accumulatePoints = accumulatePoints
            self.createReward = createReward
            self.redeemReward = redeemReward
            self.deleteReward = deleteReward
            self.adjustPoints = adjustPoints
            self.locationId = locationId
            self.expirePoints = expirePoints
            self.otherEvent = otherEvent
            self.accumulatePromotionPoints = accumulatePromotionPoints
        }
    }
}

extension Square.LoyaltyEvent.TypeValue {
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

extension Square.LoyaltyEvent.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SQUARE": .square
            case "LOYALTY_API": .loyaltyApi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .square: "SQUARE"
        case .loyaltyApi: "LOYALTY_API"
        case .other(let value): value
        }
    }
}

extension Square.LoyaltyEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Square.LoyaltyEvent {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case square
        case loyaltyApi
        case other(String)
    }
}
