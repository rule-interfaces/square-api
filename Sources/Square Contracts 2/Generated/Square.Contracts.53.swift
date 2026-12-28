public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts2.Loyalty {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rewards: Rewards.Interface, Sendable {
        public protocol Interface {
            var search: SquareContracts2.Loyalty.Rewards.Search { get }
            func create(_ request: SquareContracts2.Loyalty.Rewards.Request.Create) async throws(Square.Failure) -> Square.CreateLoyaltyRewardResponse
            func get(rewardId: String) async throws(Square.Failure) -> Square.RetrieveLoyaltyRewardResponse
            func delete(rewardId: String) async throws(Square.Failure) -> Square.DeleteLoyaltyRewardResponse
            func redeem(rewardId: String, _ request: SquareContracts2.Loyalty.Rewards.Request.Redeem) async throws(Square.Failure) -> Square.RedeemLoyaltyRewardResponse
        }
    }
}

extension SquareContracts2.Loyalty.Rewards: HTTP.Interface {}

extension SquareContracts2.Loyalty.Rewards.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/loyalty/rewards"
        HTTP.Body.json(SquareContracts2.Loyalty.Rewards.Request.Create.self)
    }
}

extension SquareContracts2.Loyalty.Rewards.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/loyalty/rewards"
        \.rewardId
    }
}

extension SquareContracts2.Loyalty.Rewards.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/loyalty/rewards"
        \.rewardId
    }
}

extension SquareContracts2.Loyalty.Rewards.Redeem: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/loyalty/rewards"
        \.rewardId
        "redeem"
        HTTP.Body.json(SquareContracts2.Loyalty.Rewards.Request.Redeem.self)
    }
}

extension SquareContracts2.Loyalty.Rewards {
    public enum Request {}
}

extension SquareContracts2.Loyalty.Rewards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var reward: Square.LoyaltyReward
        public var idempotencyKey: String

        public init(reward: Square.LoyaltyReward, idempotencyKey: String) {
            self.reward = reward
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts2.Loyalty.Rewards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redeem: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var locationId: String

        public init(idempotencyKey: String, locationId: String) {
            self.idempotencyKey = idempotencyKey
            self.locationId = locationId
        }
    }
}
