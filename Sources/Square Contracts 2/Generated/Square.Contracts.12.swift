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

extension SquareContracts2.Inventory.Adjustments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Update: Update.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: SquareContracts2.Inventory.Adjustments.Update.RequestValues.CallAsFunction) async throws(Square.Failure) -> Square.UpdateInventoryAdjustmentResponse
        }
    }
}

extension SquareContracts2.Inventory.Adjustments.Update: HTTP.Interface {}

extension SquareContracts2.Inventory.Adjustments.Update.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/inventory/adjustments/update"
        HTTP.Body.json(SquareContracts2.Inventory.Adjustments.Update.RequestValues.CallAsFunction.self)
    }
}

extension SquareContracts2.Inventory.Adjustments.Update {
    public enum RequestValues {}
}

extension SquareContracts2.Inventory.Adjustments.Update.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var adjustment: Square.InventoryAdjustment

        public init(idempotencyKey: String, adjustment: Square.InventoryAdjustment) {
            self.idempotencyKey = idempotencyKey
            self.adjustment = adjustment
        }
    }
}
