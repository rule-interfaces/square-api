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
    public struct BulkUpdate: BulkUpdate.Interface, Sendable {
        public protocol Interface {
            func update(_ request: SquareContracts3.Vendors.BulkUpdate.Request.Update) async throws(Square.Failure) -> Square.BulkUpdateVendorsResponse
        }
    }
}

extension SquareContracts3.Vendors.BulkUpdate: HTTP.Interface {}

extension SquareContracts3.Vendors.BulkUpdate.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/vendors/bulk-update"
        HTTP.Body.json(SquareContracts3.Vendors.BulkUpdate.Request.Update.self)
    }
}

extension SquareContracts3.Vendors.BulkUpdate {
    public enum Request {}
}

extension SquareContracts3.Vendors.BulkUpdate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var vendors: [String: Square.UpdateVendorRequest]

        public init(vendors: [String: Square.UpdateVendorRequest]) {
            self.vendors = vendors
        }
    }
}
