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
    public struct Restore: Restore.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: SquareContracts2.Inventory.AdjustmentReasons.Restore.RequestValues.CallAsFunction
            ) async throws(Square.Failure) -> Square.RestoreInventoryAdjustmentReasonResponse
        }
    }
}

extension SquareContracts2.Inventory.AdjustmentReasons.Restore: HTTP.Interface {}

extension SquareContracts2.Inventory.AdjustmentReasons.Restore.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/inventory/adjustment-reasons/restore"
        HTTP.Body.json(SquareContracts2.Inventory.AdjustmentReasons.Restore.RequestValues.CallAsFunction.self)
    }
}

extension SquareContracts2.Inventory.AdjustmentReasons.Restore {
    public enum RequestValues {}
}

extension SquareContracts2.Inventory.AdjustmentReasons.Restore.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var reasonId: Square.InventoryAdjustmentReasonId

        public init(reasonId: Square.InventoryAdjustmentReasonId) {
            self.reasonId = reasonId
        }
    }
}
