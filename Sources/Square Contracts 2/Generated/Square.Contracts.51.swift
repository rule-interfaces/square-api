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
    public struct Programs: Programs.Interface, Sendable {
        public protocol Interface {
            var promotions: SquareContracts2.Loyalty.Programs.Promotions { get }
            func list() async throws(Square.Failure) -> Square.ListLoyaltyProgramsResponse
            func get(programId: String) async throws(Square.Failure) -> Square.RetrieveLoyaltyProgramResponse
            func calculate(programId: String, _ request: SquareContracts2.Loyalty.Programs.Request.Calculate) async throws(Square.Failure) -> Square.CalculateLoyaltyPointsResponse
        }
    }
}

extension SquareContracts2.Loyalty.Programs: HTTP.Interface {}

extension SquareContracts2.Loyalty.Programs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/loyalty/programs"
    }
}

extension SquareContracts2.Loyalty.Programs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/loyalty/programs"
        \.programId
    }
}

extension SquareContracts2.Loyalty.Programs.Calculate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/loyalty/programs"
        \.programId
        "calculate"
        HTTP.Body.json(SquareContracts2.Loyalty.Programs.Request.Calculate.self)
    }
}

extension SquareContracts2.Loyalty.Programs {
    public enum Request {}
}

extension SquareContracts2.Loyalty.Programs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Calculate: Hashable, Sendable, JSON.Coded {
        public var orderId: String?
        public var transactionAmountMoney: Square.Money?
        public var loyaltyAccountId: String?

        public init(orderId: String? = nil, transactionAmountMoney: Square.Money? = nil, loyaltyAccountId: String? = nil) {
            self.orderId = orderId
            self.transactionAmountMoney = transactionAmountMoney
            self.loyaltyAccountId = loyaltyAccountId
        }
    }
}
