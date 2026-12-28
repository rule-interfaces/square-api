public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SquareContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OnlineCheckout: OnlineCheckout.Interface, Sendable {
        public protocol Interface {
            var locationSettings: SquareContracts3.OnlineCheckout.LocationSettings { get }
            var merchantSettings: SquareContracts3.OnlineCheckout.MerchantSettings { get }
            var paymentLinks: SquareContracts3.OnlineCheckout.PaymentLinks { get }
        }
    }
}

extension SquareContracts3.OnlineCheckout: HTTP.Interface {}
