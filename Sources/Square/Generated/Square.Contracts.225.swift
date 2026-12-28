public import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Location {
    public struct CustomAttributes: Sendable {
        package let contract: SquareContracts.API
        package let locationId: String
    }
}

extension Square.Path.Location {
    public var customAttributes: Square.Path.Location.CustomAttributes { .init(contract: contract, locationId: locationId) }
}

extension Square.Path.Location.CustomAttributes {
    public func list(
        visibilityFilter: SquareContracts2.Locations.CustomAttributes.Request.ListQuery.VisibilityFilter? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        withDefinitions: Bool? = nil
    ) async throws(Square.Failure) -> Square.ListLocationCustomAttributesResponse {
        try await self.contract.locations.customAttributes.list(
            locationId: self.locationId,
            SquareContracts2.Locations.CustomAttributes.Request.ListQuery(visibilityFilter: visibilityFilter, limit: limit, cursor: cursor, withDefinitions: withDefinitions)
        )
    }
}
