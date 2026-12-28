public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Square_Types
public import Square_Types_2

extension SquareContracts2.Inventory {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Adjustments: Adjustments.Interface, Sendable {
        public protocol Interface {
            var update: SquareContracts2.Inventory.Adjustments.Update { get }
            func get(adjustmentId: String) async throws(Square.Failure) -> Square.RetrieveInventoryAdjustmentResponse
        }
    }
}

extension SquareContracts2.Inventory.Adjustments: HTTP.Interface {}

extension SquareContracts2.Inventory.Adjustments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/inventory/adjustments"
        \.adjustmentId
    }
}
