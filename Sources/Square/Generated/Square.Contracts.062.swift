public import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Devices: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var devices: Square.Path.Devices { .init(contract: contract) }
}

extension Square.Path.Devices {
    public func list(
        cursor: String? = nil,
        sortOrder: SquareContracts1.Devices.Request.ListQuery.SortOrder? = nil,
        limit: Int64? = nil,
        locationId: String? = nil
    ) async throws(Square.Failure) -> Square.ListDevicesResponse {
        try await self.contract.devices.list(SquareContracts1.Devices.Request.ListQuery(cursor: cursor, sortOrder: sortOrder, limit: limit, locationId: locationId))
    }
}
