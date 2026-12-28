public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyReward: Hashable, Sendable, JSON.Coded {
        public var loyaltyAccountId: String
        public var rewardTierId: String
        public var id: String?
        public var status: Square.LoyaltyReward.Status?
        public var points: Int64?
        public var orderId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var redeemedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            loyaltyAccountId: String,
            rewardTierId: String,
            id: String? = nil,
            status: Square.LoyaltyReward.Status? = nil,
            points: Int64? = nil,
            orderId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            redeemedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.loyaltyAccountId = loyaltyAccountId
            self.rewardTierId = rewardTierId
            self.id = id
            self.status = status
            self.points = points
            self.orderId = orderId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.redeemedAt = redeemedAt
        }
    }
}

extension Square.LoyaltyReward.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ISSUED": .issued
            case "REDEEMED": .redeemed
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .issued: "ISSUED"
        case .redeemed: "REDEEMED"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension Square.LoyaltyReward {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issued
        case redeemed
        case deleted
        case other(String)
    }
}
