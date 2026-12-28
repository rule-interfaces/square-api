public import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Channels: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var channels: Square.Path.Channels { .init(contract: contract) }
}

extension Square.Path.Channels {
    public func list(
        referenceType: SquareContracts1.Channels.Request.ListQuery.ReferenceType? = nil,
        referenceId: String? = nil,
        status: SquareContracts1.Channels.Request.ListQuery.Status? = nil,
        cursor: String? = nil,
        limit: Int64? = nil
    ) async throws(Square.Failure) -> Square.ListChannelsResponse {
        try await self.contract.channels.list(SquareContracts1.Channels.Request.ListQuery(referenceType: referenceType, referenceId: referenceId, status: status, cursor: cursor, limit: limit))
    }
}
