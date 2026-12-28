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
    public struct Update: Update.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: SquareContracts2.Inventory.AdjustmentReasons.Update.RequestValues.CallAsFunction
            ) async throws(Square.Failure) -> Square.UpdateInventoryAdjustmentReasonResponse
        }
    }
}

extension SquareContracts2.Inventory.AdjustmentReasons.Update: HTTP.Interface {}

extension SquareContracts2.Inventory.AdjustmentReasons.Update.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/inventory/adjustment-reasons/update"
        HTTP.Body.json(SquareContracts2.Inventory.AdjustmentReasons.Update.RequestValues.CallAsFunction.self)
    }
}

extension SquareContracts2.Inventory.AdjustmentReasons.Update {
    public enum RequestValues {}
}

extension SquareContracts2.Inventory.AdjustmentReasons.Update.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var reasonId: Square.InventoryAdjustmentReasonId
        public var adjustmentReason: Square.InventoryAdjustmentReason

        public init(reasonId: Square.InventoryAdjustmentReasonId, adjustmentReason: Square.InventoryAdjustmentReason) {
            self.reasonId = reasonId
            self.adjustmentReason = adjustmentReason
        }
    }
}
