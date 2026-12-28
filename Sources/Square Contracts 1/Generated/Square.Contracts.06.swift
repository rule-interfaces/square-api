public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SquareContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var orders: SquareContracts1.V1.Orders { get }
        }
    }
}

extension SquareContracts1.V1: HTTP.Interface {}
