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
    public struct BulkUpdate: BulkUpdate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Customers.BulkUpdate.Request.Create) async throws(Square.Failure) -> Square.BulkUpdateCustomersResponse
        }
    }
}

extension SquareContracts1.Customers.BulkUpdate: HTTP.Interface {}

extension SquareContracts1.Customers.BulkUpdate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/customers/bulk-update"
        HTTP.Body.json(SquareContracts1.Customers.BulkUpdate.Request.Create.self)
    }
}

extension SquareContracts1.Customers.BulkUpdate {
    public enum Request {}
}

extension SquareContracts1.Customers.BulkUpdate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var customers: [String: Square.BulkUpdateCustomerData]

        public init(customers: [String: Square.BulkUpdateCustomerData]) {
            self.customers = customers
        }
    }
}
