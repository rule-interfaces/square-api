public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Square_Types
public import Square_Types_2

extension SquareContracts2.Inventory {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Changes: Changes.Interface, Sendable {
        public protocol Interface {
            var batchCreate: SquareContracts2.Inventory.Changes.BatchCreate { get }
            var batchRetrieve: SquareContracts2.Inventory.Changes.BatchRetrieve { get }
            func get(catalogObjectId: String, _ query: SquareContracts2.Inventory.Changes.Request.GetQuery) async throws(Square.Failure) -> Square.RetrieveInventoryChangesResponse
        }
    }
}

extension SquareContracts2.Inventory.Changes: HTTP.Interface {}

extension SquareContracts2.Inventory.Changes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/inventory/adjustment/{}", "v2/inventory/adjustments/{}", "v2/inventory/physical-count/{}", "v2/inventory/physical-counts/{}")
        "v2/inventory"
        \.catalogObjectId
        "changes"
        HTTP.Query.form(SquareContracts2.Inventory.Changes.Request.GetQuery.self)
    }
}

extension SquareContracts2.Inventory.Changes {
    public enum Request {}
}

extension SquareContracts2.Inventory.Changes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var locationIds: String?
        public var cursor: String?

        public init(locationIds: String? = nil, cursor: String? = nil) {
            self.locationIds = locationIds
            self.cursor = cursor
        }
    }
}
