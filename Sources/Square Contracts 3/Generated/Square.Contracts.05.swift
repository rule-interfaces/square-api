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
    public struct BatchRetrieve: BatchRetrieve.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts3.Orders.BatchRetrieve.Request.Create) async throws(Square.Failure) -> Square.BatchRetrieveOrdersResponse
        }
    }
}

extension SquareContracts3.Orders.BatchRetrieve: HTTP.Interface {}

extension SquareContracts3.Orders.BatchRetrieve.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/orders/batch-retrieve"
        HTTP.Body.json(SquareContracts3.Orders.BatchRetrieve.Request.Create.self)
    }
}

extension SquareContracts3.Orders.BatchRetrieve {
    public enum Request {}
}

extension SquareContracts3.Orders.BatchRetrieve.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var orderIds: [String]
        public var locationId: String?

        public init(orderIds: [String], locationId: String? = nil) {
            self.orderIds = orderIds
            self.locationId = locationId
        }
    }
}
