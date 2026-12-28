public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts3.Vendors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkRetrieve: BulkRetrieve.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts3.Vendors.BulkRetrieve.Request.Create) async throws(Square.Failure) -> Square.BulkRetrieveVendorsResponse
        }
    }
}

extension SquareContracts3.Vendors.BulkRetrieve: HTTP.Interface {}

extension SquareContracts3.Vendors.BulkRetrieve.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vendors/bulk-retrieve"
        HTTP.Body.json(SquareContracts3.Vendors.BulkRetrieve.Request.Create.self)
    }
}

extension SquareContracts3.Vendors.BulkRetrieve {
    public enum Request {}
}

extension SquareContracts3.Vendors.BulkRetrieve.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var vendorIds: [String]?

        public init(vendorIds: [String]? = nil) {
            self.vendorIds = vendorIds
        }
    }
}
