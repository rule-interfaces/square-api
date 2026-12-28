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
    public struct PhysicalCounts: PhysicalCounts.Interface, Sendable {
        public protocol Interface {
            func get(physicalCountId: String) async throws(Square.Failure) -> Square.RetrieveInventoryPhysicalCountResponse
        }
    }
}

extension SquareContracts2.Inventory.PhysicalCounts: HTTP.Interface {}

extension SquareContracts2.Inventory.PhysicalCounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/inventory/physical-counts"
        \.physicalCountId
    }
}
