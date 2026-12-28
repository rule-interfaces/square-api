public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyPromotion: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var incentive: Square.LoyaltyPromotionIncentive
        public var availableTime: Square.LoyaltyPromotionAvailableTimeData
        public var id: String?
        public var triggerLimit: Square.LoyaltyPromotionTriggerLimit?
        public var status: Square.LoyaltyPromotion.Status?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var loyaltyProgramId: String?
        public var minimumSpendAmountMoney: Square.Money?
        public var qualifyingItemVariationIds: [String]?
        public var qualifyingCategoryIds: [String]?

        public init(
            name: String,
            incentive: Square.LoyaltyPromotionIncentive,
            availableTime: Square.LoyaltyPromotionAvailableTimeData,
            id: String? = nil,
            triggerLimit: Square.LoyaltyPromotionTriggerLimit? = nil,
            status: Square.LoyaltyPromotion.Status? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            loyaltyProgramId: String? = nil,
            minimumSpendAmountMoney: Square.Money? = nil,
            qualifyingItemVariationIds: [String]? = nil,
            qualifyingCategoryIds: [String]? = nil
        ) {
            self.name = name
            self.incentive = incentive
            self.availableTime = availableTime
            self.id = id
            self.triggerLimit = triggerLimit
            self.status = status
            self.createdAt = createdAt
            self.canceledAt = canceledAt
            self.updatedAt = updatedAt
            self.loyaltyProgramId = loyaltyProgramId
            self.minimumSpendAmountMoney = minimumSpendAmountMoney
            self.qualifyingItemVariationIds = qualifyingItemVariationIds
            self.qualifyingCategoryIds = qualifyingCategoryIds
        }
    }
}

extension Square.LoyaltyPromotion.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "ENDED": .ended
            case "CANCELED": .canceled
            case "SCHEDULED": .scheduled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .ended: "ENDED"
        case .canceled: "CANCELED"
        case .scheduled: "SCHEDULED"
        case .other(let value): value
        }
    }
}

extension Square.LoyaltyPromotion {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case ended
        case canceled
        case scheduled
        case other(String)
    }
}
