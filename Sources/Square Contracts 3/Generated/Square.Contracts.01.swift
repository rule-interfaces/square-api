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
    public struct LocationSettings: LocationSettings.Interface, Sendable {
        public protocol Interface {
            func get(locationId: String) async throws(Square.Failure) -> Square.RetrieveLocationSettingsResponse
            func update(locationId: String, _ request: SquareContracts3.OnlineCheckout.LocationSettings.Request.Update) async throws(Square.Failure) -> Square.UpdateLocationSettingsResponse
        }
    }
}

extension SquareContracts3.OnlineCheckout.LocationSettings: HTTP.Interface {}

extension SquareContracts3.OnlineCheckout.LocationSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/online-checkout/location-settings"
        \.locationId
    }
}

extension SquareContracts3.OnlineCheckout.LocationSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/online-checkout/location-settings"
        \.locationId
        HTTP.Body.json(SquareContracts3.OnlineCheckout.LocationSettings.Request.Update.self)
    }
}

extension SquareContracts3.OnlineCheckout.LocationSettings {
    public enum Request {}
}

extension SquareContracts3.OnlineCheckout.LocationSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var locationSettings: Square.CheckoutLocationSettings

        public init(locationSettings: Square.CheckoutLocationSettings) {
            self.locationSettings = locationSettings
        }
    }
}
