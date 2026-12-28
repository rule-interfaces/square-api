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

extension SquareContracts2.Inventory.AdjustmentReasons {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: SquareContracts2.Inventory.AdjustmentReasons.Delete.RequestValues.CallAsFunction
            ) async throws(Square.Failure) -> Square.DeleteInventoryAdjustmentReasonResponse
        }
    }
}

extension SquareContracts2.Inventory.AdjustmentReasons.Delete: HTTP.Interface {}

extension SquareContracts2.Inventory.AdjustmentReasons.Delete.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/inventory/adjustment-reasons/delete"
        HTTP.Body.json(SquareContracts2.Inventory.AdjustmentReasons.Delete.RequestValues.CallAsFunction.self)
    }
}

extension SquareContracts2.Inventory.AdjustmentReasons.Delete {
    public enum RequestValues {}
}

extension SquareContracts2.Inventory.AdjustmentReasons.Delete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var reasonId: Square.InventoryAdjustmentReasonId

        public init(reasonId: Square.InventoryAdjustmentReasonId) {
            self.reasonId = reasonId
        }
    }
}
