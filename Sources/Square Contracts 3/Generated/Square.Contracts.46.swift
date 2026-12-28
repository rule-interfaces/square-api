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
    public struct Vendors: Vendors.Interface, Sendable {
        public protocol Interface {
            var bulkCreate: SquareContracts3.Vendors.BulkCreate { get }
            var bulkRetrieve: SquareContracts3.Vendors.BulkRetrieve { get }
            var bulkUpdate: SquareContracts3.Vendors.BulkUpdate { get }
            var create: SquareContracts3.Vendors.Create { get }
            var search: SquareContracts3.Vendors.Search { get }
            func get(vendorId: String) async throws(Square.Failure) -> Square.RetrieveVendorResponse
            func update(vendorId: String, _ request: SquareContracts3.Vendors.Request.Update) async throws(Square.Failure) -> Square.UpdateVendorResponse
        }
    }
}

extension SquareContracts3.Vendors: HTTP.Interface {}

extension SquareContracts3.Vendors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/vendors"
        \.vendorId
    }
}

extension SquareContracts3.Vendors.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("v2/vendors/bulk-update")
        "v2/vendors"
        \.vendorId
        HTTP.Body.json(SquareContracts3.Vendors.Request.Update.self)
    }
}

extension SquareContracts3.Vendors {
    public enum Request {}
}

extension SquareContracts3.Vendors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var vendor: Square.Vendor
        public var idempotencyKey: String?

        public init(vendor: Square.Vendor, idempotencyKey: String? = nil) {
            self.vendor = vendor
            self.idempotencyKey = idempotencyKey
        }
    }
}
