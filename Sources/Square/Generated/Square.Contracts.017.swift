import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Bookings {
    public struct CustomAttributeDefinitions: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Bookings {
    public var customAttributeDefinitions: Square.Path.Bookings.CustomAttributeDefinitions { .init(contract: contract) }
}

extension Square.Path.Bookings.CustomAttributeDefinitions {
    public func list(limit: Int64? = nil, cursor: String? = nil) async throws(Square.Failure) -> Square.ListBookingCustomAttributeDefinitionsResponse {
        try await self.contract.bookings.customAttributeDefinitions.list(SquareContracts1.Bookings.CustomAttributeDefinitions.Request.ListQuery(limit: limit, cursor: cursor))
    }

    public func create(
        customAttributeDefinition: Square.CustomAttributeDefinition,
        idempotencyKey: String? = nil
    ) async throws(Square.Failure) -> Square.CreateBookingCustomAttributeDefinitionResponse {
        try await self.contract.bookings.customAttributeDefinitions.create(
            SquareContracts1.Bookings.CustomAttributeDefinitions.Request.Create(customAttributeDefinition: customAttributeDefinition, idempotencyKey: idempotencyKey)
        )
    }
}
