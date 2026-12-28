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

extension SquareContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inventory: Inventory.Interface, Sendable {
        public protocol Interface {
            var adjustmentReasons: SquareContracts2.Inventory.AdjustmentReasons { get }
            var adjustment: SquareContracts2.Inventory.Adjustment { get }
            var adjustments: SquareContracts2.Inventory.Adjustments { get }
            var batchChange: SquareContracts2.Inventory.BatchChange { get }
            var batchRetrieveChanges: SquareContracts2.Inventory.BatchRetrieveChanges { get }
            var batchRetrieveCounts: SquareContracts2.Inventory.BatchRetrieveCounts { get }
            var changes: SquareContracts2.Inventory.Changes { get }
            var counts: SquareContracts2.Inventory.Counts { get }
            var physicalCount: SquareContracts2.Inventory.PhysicalCount { get }
            var physicalCounts: SquareContracts2.Inventory.PhysicalCounts { get }
            func get(catalogObjectId: String, _ query: SquareContracts2.Inventory.Request.GetQuery) async throws(Square.Failure) -> Square.RetrieveInventoryCountResponse
        }
    }
}

extension SquareContracts2.Inventory: HTTP.Interface {}

extension SquareContracts2.Inventory.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/inventory/adjustment-reasons")
        "v2/inventory"
        \.catalogObjectId
        HTTP.Query.form(SquareContracts2.Inventory.Request.GetQuery.self)
    }
}

extension SquareContracts2.Inventory {
    public enum Request {}
}

extension SquareContracts2.Inventory.Request {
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
