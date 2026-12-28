public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SquareContracts2.Loyalty {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var search: SquareContracts2.Loyalty.Events.Search { get }
        }
    }
}

extension SquareContracts2.Loyalty.Events: HTTP.Interface {}
