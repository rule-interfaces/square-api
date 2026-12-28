public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SquareContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Loyalty: Loyalty.Interface, Sendable {
        public protocol Interface {
            var accounts: SquareContracts2.Loyalty.Accounts { get }
            var events: SquareContracts2.Loyalty.Events { get }
            var programs: SquareContracts2.Loyalty.Programs { get }
            var rewards: SquareContracts2.Loyalty.Rewards { get }
        }
    }
}

extension SquareContracts2.Loyalty: HTTP.Interface {}
