import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path {
    public struct Location: Sendable {
        package let contract: SquareContracts.API
        package let locationId: String
    }
}

extension Square.Path {
    public func location(_ locationId: String) -> Square.Path.Location { .init(contract: contract, locationId: locationId) }
}

extension Square.Path.Location {
    public func get() async throws(Square.Failure) -> Square.RetrieveLocationResponse { try await self.contract.locations.get(locationId: self.locationId) }

    public func update(location: Square.Location? = nil) async throws(Square.Failure) -> Square.UpdateLocationResponse {
        try await self.contract.locations.update(locationId: self.locationId, SquareContracts2.Locations.Request.Update(location: location))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func checkouts(
        idempotencyKey: String,
        order: Square.CreateOrderRequest,
        askForShippingAddress: Bool? = nil,
        merchantSupportEmail: String? = nil,
        prePopulateBuyerEmail: String? = nil,
        prePopulateShippingAddress: Square.Address? = nil,
        redirectUrl: String? = nil,
        additionalRecipients: [Square.ChargeRequestAdditionalRecipient]? = nil,
        note: String? = nil
    ) async throws(Square.Failure) -> Square.CreateCheckoutResponse {
        try await self.contract.locations.checkouts(
            locationId: self.locationId,
            SquareContracts2.Locations.Request.Checkouts(
                idempotencyKey: idempotencyKey,
                order: order,
                askForShippingAddress: askForShippingAddress,
                merchantSupportEmail: merchantSupportEmail,
                prePopulateBuyerEmail: prePopulateBuyerEmail,
                prePopulateShippingAddress: prePopulateShippingAddress,
                redirectUrl: redirectUrl,
                additionalRecipients: additionalRecipients,
                note: note
            )
        )
    }
}
