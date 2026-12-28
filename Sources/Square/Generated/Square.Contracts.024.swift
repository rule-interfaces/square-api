import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Bookings {
    public struct CustomAttributeDefinition: Sendable {
        package let contract: SquareContracts.API
        package let key: String
    }
}

extension Square.Path.Bookings {
    public func customAttributeDefinition(_ key: String) -> Square.Path.Bookings.CustomAttributeDefinition { .init(contract: contract, key: key) }
}

extension Square.Path.Bookings.CustomAttributeDefinition {
    public func get(version: Int64? = nil) async throws(Square.Failure) -> Square.RetrieveBookingCustomAttributeDefinitionResponse {
        try await self.contract.bookings.customAttributeDefinitions.get(key: self.key, SquareContracts1.Bookings.CustomAttributeDefinitions.Request.GetQuery(version: version))
    }

    public func update(
        customAttributeDefinition: Square.CustomAttributeDefinition,
        idempotencyKey: String? = nil
    ) async throws(Square.Failure) -> Square.UpdateBookingCustomAttributeDefinitionResponse {
        try await self.contract.bookings.customAttributeDefinitions.update(
            key: self.key,
            SquareContracts1.Bookings.CustomAttributeDefinitions.Request.Update(customAttributeDefinition: customAttributeDefinition, idempotencyKey: idempotencyKey)
        )
    }

    public func delete() async throws(Square.Failure) -> Square.DeleteBookingCustomAttributeDefinitionResponse { try await self.contract.bookings.customAttributeDefinitions.delete(key: self.key) }
}
