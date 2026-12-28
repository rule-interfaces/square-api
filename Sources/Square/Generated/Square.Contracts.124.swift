import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Locations.CustomAttributes {
    public struct BulkUpsert: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Locations.CustomAttributes {
    public var bulkUpsert: Square.Path.Locations.CustomAttributes.BulkUpsert { .init(contract: contract) }
}

extension Square.Path.Locations.CustomAttributes.BulkUpsert {
    public func create(
        values: [String: Square.BulkUpsertLocationCustomAttributesRequestLocationCustomAttributeUpsertRequest]
    ) async throws(Square.Failure) -> Square.BulkUpsertLocationCustomAttributesResponse {
        try await self.contract.locations.customAttributes.bulkUpsert.create(SquareContracts2.Locations.CustomAttributes.BulkUpsert.Request.Create(values: values))
    }
}
