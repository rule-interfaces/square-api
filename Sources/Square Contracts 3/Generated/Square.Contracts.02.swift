public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts3.OnlineCheckout {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MerchantSettings: MerchantSettings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Square.Failure) -> Square.RetrieveMerchantSettingsResponse
            func update(_ request: SquareContracts3.OnlineCheckout.MerchantSettings.Request.Update) async throws(Square.Failure) -> Square.UpdateMerchantSettingsResponse
        }
    }
}

extension SquareContracts3.OnlineCheckout.MerchantSettings: HTTP.Interface {}

extension SquareContracts3.OnlineCheckout.MerchantSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/online-checkout/merchant-settings"
    }
}

extension SquareContracts3.OnlineCheckout.MerchantSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/online-checkout/merchant-settings"
        HTTP.Body.json(SquareContracts3.OnlineCheckout.MerchantSettings.Request.Update.self)
    }
}

extension SquareContracts3.OnlineCheckout.MerchantSettings {
    public enum Request {}
}

extension SquareContracts3.OnlineCheckout.MerchantSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var merchantSettings: Square.CheckoutMerchantSettings

        public init(merchantSettings: Square.CheckoutMerchantSettings) {
            self.merchantSettings = merchantSettings
        }
    }
}
