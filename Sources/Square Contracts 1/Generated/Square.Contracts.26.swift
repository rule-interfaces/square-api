public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SquareContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CashDrawers: CashDrawers.Interface, Sendable {
        public protocol Interface {
            var shifts: SquareContracts1.CashDrawers.Shifts { get }
        }
    }
}

extension SquareContracts1.CashDrawers: HTTP.Interface {}
