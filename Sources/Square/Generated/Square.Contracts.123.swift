import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Locations.CustomAttributes {
    public struct BulkDelete: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Locations.CustomAttributes {
    public var bulkDelete: Square.Path.Locations.CustomAttributes.BulkDelete { .init(contract: contract) }
}

extension Square.Path.Locations.CustomAttributes.BulkDelete {
    public func create(
        values: [String: Square.BulkDeleteLocationCustomAttributesRequestLocationCustomAttributeDeleteRequest]
    ) async throws(Square.Failure) -> Square.BulkDeleteLocationCustomAttributesResponse {
        try await self.contract.locations.customAttributes.bulkDelete.create(SquareContracts2.Locations.CustomAttributes.BulkDelete.Request.Create(values: values))
    }
}
