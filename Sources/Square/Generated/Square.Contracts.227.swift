import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Location {
    public struct CustomAttribute: Sendable {
        package let contract: SquareContracts.API
        package let locationId: String
        package let key: String
    }
}

extension Square.Path.Location {
    public func customAttribute(_ key: String) -> Square.Path.Location.CustomAttribute { .init(contract: contract, locationId: locationId, key: key) }
}

extension Square.Path.Location.CustomAttribute {
    public func get(withDefinition: Bool? = nil, version: Int64? = nil) async throws(Square.Failure) -> Square.RetrieveLocationCustomAttributeResponse {
        try await self.contract.locations.customAttributes.get(
            locationId: self.locationId,
            key: self.key,
            SquareContracts2.Locations.CustomAttributes.Request.GetQuery(withDefinition: withDefinition, version: version)
        )
    }

    public func upsert(customAttribute: Square.CustomAttribute, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.UpsertLocationCustomAttributeResponse {
        try await self.contract.locations.customAttributes.upsert(
            locationId: self.locationId,
            key: self.key,
            SquareContracts2.Locations.CustomAttributes.Request.Upsert(customAttribute: customAttribute, idempotencyKey: idempotencyKey)
        )
    }

    public func delete() async throws(Square.Failure) -> Square.DeleteLocationCustomAttributeResponse {
        try await self.contract.locations.customAttributes.delete(locationId: self.locationId, key: self.key)
    }
}
