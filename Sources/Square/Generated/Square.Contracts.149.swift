import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.OnlineCheckout {
    public struct LocationSetting: Sendable {
        package let contract: SquareContracts.API
        package let locationId: String
    }
}

extension Square.Path.OnlineCheckout {
    public func locationSetting(_ locationId: String) -> Square.Path.OnlineCheckout.LocationSetting { .init(contract: contract, locationId: locationId) }
}

extension Square.Path.OnlineCheckout.LocationSetting {
    public func get() async throws(Square.Failure) -> Square.RetrieveLocationSettingsResponse { try await self.contract.onlineCheckout.locationSettings.get(locationId: self.locationId) }

    public func update(locationSettings: Square.CheckoutLocationSettings) async throws(Square.Failure) -> Square.UpdateLocationSettingsResponse {
        try await self.contract.onlineCheckout.locationSettings.update(locationId: self.locationId, SquareContracts3.OnlineCheckout.LocationSettings.Request.Update(locationSettings: locationSettings))
    }
}
