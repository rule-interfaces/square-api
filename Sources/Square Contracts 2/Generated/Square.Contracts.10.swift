public import Form
public import Form_Macros
public import HTTP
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
    public struct AdjustmentReasons: AdjustmentReasons.Interface, Sendable {
        public protocol Interface {
            var create: SquareContracts2.Inventory.AdjustmentReasons.Create { get }
            var delete: SquareContracts2.Inventory.AdjustmentReasons.Delete { get }
            var restore: SquareContracts2.Inventory.AdjustmentReasons.Restore { get }
            var retrieve: SquareContracts2.Inventory.AdjustmentReasons.Retrieve { get }
            var update: SquareContracts2.Inventory.AdjustmentReasons.Update { get }
            func list(_ query: SquareContracts2.Inventory.AdjustmentReasons.Request.ListQuery) async throws(Square.Failure) -> Square.ListInventoryAdjustmentReasonsResponse
        }
    }
}

extension SquareContracts2.Inventory.AdjustmentReasons: HTTP.Interface {}

extension SquareContracts2.Inventory.AdjustmentReasons.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/inventory/adjustment-reasons"
        HTTP.Query.form(SquareContracts2.Inventory.AdjustmentReasons.Request.ListQuery.self)
    }
}

extension SquareContracts2.Inventory.AdjustmentReasons {
    public enum Request {}
}

extension SquareContracts2.Inventory.AdjustmentReasons.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeDeleted: Bool?
        public var includeSystemCodes: Bool?

        public init(includeDeleted: Bool? = nil, includeSystemCodes: Bool? = nil) {
            self.includeDeleted = includeDeleted
            self.includeSystemCodes = includeSystemCodes
        }
    }
}
