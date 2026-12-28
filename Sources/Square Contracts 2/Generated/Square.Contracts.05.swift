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
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: SquareContracts2.Inventory.AdjustmentReasons.Create.RequestValues.CallAsFunction
            ) async throws(Square.Failure) -> Square.CreateInventoryAdjustmentReasonResponse
        }
    }
}

extension SquareContracts2.Inventory.AdjustmentReasons.Create: HTTP.Interface {}

extension SquareContracts2.Inventory.AdjustmentReasons.Create.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/inventory/adjustment-reasons/create"
        HTTP.Body.json(SquareContracts2.Inventory.AdjustmentReasons.Create.RequestValues.CallAsFunction.self)
    }
}

extension SquareContracts2.Inventory.AdjustmentReasons.Create {
    public enum RequestValues {}
}

extension SquareContracts2.Inventory.AdjustmentReasons.Create.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var adjustmentReason: Square.InventoryAdjustmentReason

        public init(idempotencyKey: String, adjustmentReason: Square.InventoryAdjustmentReason) {
            self.idempotencyKey = idempotencyKey
            self.adjustmentReason = adjustmentReason
        }
    }
}
