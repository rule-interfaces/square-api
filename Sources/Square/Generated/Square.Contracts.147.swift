import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.OnlineCheckout {
    public struct MerchantSettings: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.OnlineCheckout {
    public var merchantSettings: Square.Path.OnlineCheckout.MerchantSettings { .init(contract: contract) }
}

extension Square.Path.OnlineCheckout.MerchantSettings {
    public func get() async throws(Square.Failure) -> Square.RetrieveMerchantSettingsResponse { try await self.contract.onlineCheckout.merchantSettings.get() }

    public func update(merchantSettings: Square.CheckoutMerchantSettings) async throws(Square.Failure) -> Square.UpdateMerchantSettingsResponse {
        try await self.contract.onlineCheckout.merchantSettings.update(SquareContracts3.OnlineCheckout.MerchantSettings.Request.Update(merchantSettings: merchantSettings))
    }
}
