public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts3.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clone: Clone.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts3.Orders.Clone.Request.Create) async throws(Square.Failure) -> Square.CloneOrderResponse
        }
    }
}

extension SquareContracts3.Orders.Clone: HTTP.Interface {}

extension SquareContracts3.Orders.Clone.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/orders/clone"
        HTTP.Body.json(SquareContracts3.Orders.Clone.Request.Create.self)
    }
}

extension SquareContracts3.Orders.Clone {
    public enum Request {}
}

extension SquareContracts3.Orders.Clone.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var orderId: String
        public var version: Int64?
        public var idempotencyKey: String?

        public init(orderId: String, version: Int64? = nil, idempotencyKey: String? = nil) {
            self.orderId = orderId
            self.version = version
            self.idempotencyKey = idempotencyKey
        }
    }
}
