public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SquareContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Terminals: Terminals.Interface, Sendable {
        public protocol Interface {
            var actions: SquareContracts3.Terminals.Actions { get }
            var checkouts: SquareContracts3.Terminals.Checkouts { get }
            var refunds: SquareContracts3.Terminals.Refunds { get }
        }
    }
}

extension SquareContracts3.Terminals: HTTP.Interface {}
