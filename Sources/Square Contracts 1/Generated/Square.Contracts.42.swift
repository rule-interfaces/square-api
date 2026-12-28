public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts1.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkDelete: BulkDelete.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Customers.BulkDelete.Request.Create) async throws(Square.Failure) -> Square.BulkDeleteCustomersResponse
        }
    }
}

extension SquareContracts1.Customers.BulkDelete: HTTP.Interface {}

extension SquareContracts1.Customers.BulkDelete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/customers/bulk-delete"
        HTTP.Body.json(SquareContracts1.Customers.BulkDelete.Request.Create.self)
    }
}

extension SquareContracts1.Customers.BulkDelete {
    public enum Request {}
}

extension SquareContracts1.Customers.BulkDelete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var customerIds: [String]

        public init(customerIds: [String]) {
            self.customerIds = customerIds
        }
    }
}
