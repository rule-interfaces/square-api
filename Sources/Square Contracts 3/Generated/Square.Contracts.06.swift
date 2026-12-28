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

extension SquareContracts3.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calculate: Calculate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts3.Orders.Calculate.Request.Create) async throws(Square.Failure) -> Square.CalculateOrderResponse
        }
    }
}

extension SquareContracts3.Orders.Calculate: HTTP.Interface {}

extension SquareContracts3.Orders.Calculate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/orders/calculate"
        HTTP.Body.json(SquareContracts3.Orders.Calculate.Request.Create.self)
    }
}

extension SquareContracts3.Orders.Calculate {
    public enum Request {}
}

extension SquareContracts3.Orders.Calculate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var order: Square.Order
        public var proposedRewards: [Square.OrderReward]?

        @inline(never)
        public init(order: Square.Order, proposedRewards: [Square.OrderReward]? = nil) {
            self.order = order
            self.proposedRewards = proposedRewards
        }
    }
}
