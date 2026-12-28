public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SquareContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApplePay: ApplePay.Interface, Sendable {
        public protocol Interface {
            var domains: SquareContracts1.ApplePay.Domains { get }
        }
    }
}

extension SquareContracts1.ApplePay: HTTP.Interface {}
