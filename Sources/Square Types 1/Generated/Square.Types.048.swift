public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchLoyaltyRewardsRequestLoyaltyRewardQuery: Hashable, Sendable, JSON.Coded {
        public var loyaltyAccountId: String
        public var status: Square.SearchLoyaltyRewardsRequestLoyaltyRewardQuery.Status?

        public init(loyaltyAccountId: String, status: Square.SearchLoyaltyRewardsRequestLoyaltyRewardQuery.Status? = nil) {
            self.loyaltyAccountId = loyaltyAccountId
            self.status = status
        }
    }
}

extension Square.SearchLoyaltyRewardsRequestLoyaltyRewardQuery.Status {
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

extension Square.SearchLoyaltyRewardsRequestLoyaltyRewardQuery {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issued
        case redeemed
        case deleted
        case other(String)
    }
}
