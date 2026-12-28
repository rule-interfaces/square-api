public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var batchRetrieve: SquareContracts3.Orders.BatchRetrieve { get }
            var calculate: SquareContracts3.Orders.Calculate { get }
            var clone: SquareContracts3.Orders.Clone { get }
            var customAttributeDefinitions: SquareContracts3.Orders.CustomAttributeDefinitions { get }
            var customAttributes: SquareContracts3.Orders.CustomAttributes { get }
            var search: SquareContracts3.Orders.Search { get }
            func create(_ request: SquareContracts3.Orders.Request.Create) async throws(Square.Failure) -> Square.CreateOrderResponse
            func get(orderId: String) async throws(Square.Failure) -> Square.RetrieveOrderResponse
            func update(orderId: String, _ request: SquareContracts3.Orders.Request.Update) async throws(Square.Failure) -> Square.UpdateOrderResponse
            func pay(orderId: String, _ request: SquareContracts3.Orders.Request.Pay) async throws(Square.Failure) -> Square.PayOrderResponse
        }
    }
}

extension SquareContracts3.Orders: HTTP.Interface {}

extension SquareContracts3.Orders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/orders"
        HTTP.Body.json(SquareContracts3.Orders.Request.Create.self)
    }
}

extension SquareContracts3.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/orders/custom-attribute-definitions")
        "v2/orders"
        \.orderId
    }
}

extension SquareContracts3.Orders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/orders"
        \.orderId
        HTTP.Body.json(SquareContracts3.Orders.Request.Update.self)
    }
}

extension SquareContracts3.Orders.Pay: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/orders"
        \.orderId
        "pay"
        HTTP.Body.json(SquareContracts3.Orders.Request.Pay.self)
    }
}

extension SquareContracts3.Orders {
    public enum Request {}
}

extension SquareContracts3.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var order: Square.Order?
        public var idempotencyKey: String?

        @inline(never)
        public init(order: Square.Order? = nil, idempotencyKey: String? = nil) {
            self.order = order
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts3.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var order: Square.Order?
        public var fieldsToClear: [String]?
        public var idempotencyKey: String?

        @inline(never)
        public init(order: Square.Order? = nil, fieldsToClear: [String]? = nil, idempotencyKey: String? = nil) {
            self.order = order
            self.fieldsToClear = fieldsToClear
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts3.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pay: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var orderVersion: Int64?
        public var paymentIds: [String]?

        public init(idempotencyKey: String, orderVersion: Int64? = nil, paymentIds: [String]? = nil) {
            self.idempotencyKey = idempotencyKey
            self.orderVersion = orderVersion
            self.paymentIds = paymentIds
        }
    }
}
