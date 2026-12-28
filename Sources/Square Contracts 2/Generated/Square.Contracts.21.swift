public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SquareContracts2.Inventory {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Counts: Counts.Interface, Sendable {
        public protocol Interface {
            var batchRetrieve: SquareContracts2.Inventory.Counts.BatchRetrieve { get }
        }
    }
}

extension SquareContracts2.Inventory.Counts: HTTP.Interface {}
