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
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var search: SquareContracts2.Loyalty.Accounts.Search { get }
            func create(_ request: SquareContracts2.Loyalty.Accounts.Request.Create) async throws(Square.Failure) -> Square.CreateLoyaltyAccountResponse
            func get(accountId: String) async throws(Square.Failure) -> Square.RetrieveLoyaltyAccountResponse
            func accumulate(accountId: String, _ request: SquareContracts2.Loyalty.Accounts.Request.Accumulate) async throws(Square.Failure) -> Square.AccumulateLoyaltyPointsResponse
            func adjust(accountId: String, _ request: SquareContracts2.Loyalty.Accounts.Request.Adjust) async throws(Square.Failure) -> Square.AdjustLoyaltyPointsResponse
        }
    }
}

extension SquareContracts2.Loyalty.Accounts: HTTP.Interface {}

extension SquareContracts2.Loyalty.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/loyalty/accounts"
        HTTP.Body.json(SquareContracts2.Loyalty.Accounts.Request.Create.self)
    }
}

extension SquareContracts2.Loyalty.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/loyalty/accounts"
        \.accountId
    }
}

extension SquareContracts2.Loyalty.Accounts.Accumulate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/loyalty/accounts"
        \.accountId
        "accumulate"
        HTTP.Body.json(SquareContracts2.Loyalty.Accounts.Request.Accumulate.self)
    }
}

extension SquareContracts2.Loyalty.Accounts.Adjust: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/loyalty/accounts"
        \.accountId
        "adjust"
        HTTP.Body.json(SquareContracts2.Loyalty.Accounts.Request.Adjust.self)
    }
}

extension SquareContracts2.Loyalty.Accounts {
    public enum Request {}
}

extension SquareContracts2.Loyalty.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var loyaltyAccount: Square.LoyaltyAccount
        public var idempotencyKey: String

        public init(loyaltyAccount: Square.LoyaltyAccount, idempotencyKey: String) {
            self.loyaltyAccount = loyaltyAccount
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts2.Loyalty.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Accumulate: Hashable, Sendable, JSON.Coded {
        public var accumulatePoints: Square.LoyaltyEventAccumulatePoints
        public var idempotencyKey: String
        public var locationId: String

        public init(accumulatePoints: Square.LoyaltyEventAccumulatePoints, idempotencyKey: String, locationId: String) {
            self.accumulatePoints = accumulatePoints
            self.idempotencyKey = idempotencyKey
            self.locationId = locationId
        }
    }
}

extension SquareContracts2.Loyalty.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Adjust: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var adjustPoints: Square.LoyaltyEventAdjustPoints
        public var allowNegativeBalance: Bool?

        public init(idempotencyKey: String, adjustPoints: Square.LoyaltyEventAdjustPoints, allowNegativeBalance: Bool? = nil) {
            self.idempotencyKey = idempotencyKey
            self.adjustPoints = adjustPoints
            self.allowNegativeBalance = allowNegativeBalance
        }
    }
}
