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

extension SquareContracts1.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkCreate: BulkCreate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Customers.BulkCreate.Request.Create) async throws(Square.Failure) -> Square.BulkCreateCustomersResponse
        }
    }
}

extension SquareContracts1.Customers.BulkCreate: HTTP.Interface {}

extension SquareContracts1.Customers.BulkCreate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/customers/bulk-create"
        HTTP.Body.json(SquareContracts1.Customers.BulkCreate.Request.Create.self)
    }
}

extension SquareContracts1.Customers.BulkCreate {
    public enum Request {}
}

extension SquareContracts1.Customers.BulkCreate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var customers: [String: Square.BulkCreateCustomerData]

        public init(customers: [String: Square.BulkCreateCustomerData]) {
            self.customers = customers
        }
    }
}
