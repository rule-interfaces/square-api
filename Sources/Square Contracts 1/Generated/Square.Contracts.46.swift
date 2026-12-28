public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts1.Customers.CustomAttributes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkUpsert: BulkUpsert.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Customers.CustomAttributes.BulkUpsert.Request.Create) async throws(Square.Failure) -> Square.BulkUpsertCustomerCustomAttributesResponse
        }
    }
}

extension SquareContracts1.Customers.CustomAttributes.BulkUpsert: HTTP.Interface {}

extension SquareContracts1.Customers.CustomAttributes.BulkUpsert.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/customers/custom-attributes/bulk-upsert"
        HTTP.Body.json(SquareContracts1.Customers.CustomAttributes.BulkUpsert.Request.Create.self)
    }
}

extension SquareContracts1.Customers.CustomAttributes.BulkUpsert {
    public enum Request {}
}

extension SquareContracts1.Customers.CustomAttributes.BulkUpsert.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var values: [String: Square.BulkUpsertCustomerCustomAttributesRequestCustomerCustomAttributeUpsertRequest]

        public init(values: [String: Square.BulkUpsertCustomerCustomAttributesRequestCustomerCustomAttributeUpsertRequest]) {
            self.values = values
        }
    }
}
