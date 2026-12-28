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

extension SquareContracts2.Loyalty.Rewards {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts2.Loyalty.Rewards.Search.Request.Create) async throws(Square.Failure) -> Square.SearchLoyaltyRewardsResponse
        }
    }
}

extension SquareContracts2.Loyalty.Rewards.Search: HTTP.Interface {}

extension SquareContracts2.Loyalty.Rewards.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/loyalty/rewards/search"
        HTTP.Body.json(SquareContracts2.Loyalty.Rewards.Search.Request.Create.self)
    }
}

extension SquareContracts2.Loyalty.Rewards.Search {
    public enum Request {}
}

extension SquareContracts2.Loyalty.Rewards.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: Square.SearchLoyaltyRewardsRequestLoyaltyRewardQuery?
        public var limit: Int64?
        public var cursor: String?

        public init(query: Square.SearchLoyaltyRewardsRequestLoyaltyRewardQuery? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.query = query
            self.limit = limit
            self.cursor = cursor
        }
    }
}
