import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Channels {
    public struct BulkRetrieve: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Channels {
    public var bulkRetrieve: Square.Path.Channels.BulkRetrieve { .init(contract: contract) }
}

extension Square.Path.Channels.BulkRetrieve {
    public func create(channelIds: [String]) async throws(Square.Failure) -> Square.BulkRetrieveChannelsResponse {
        try await self.contract.channels.bulkRetrieve.create(SquareContracts1.Channels.BulkRetrieve.Request.Create(channelIds: channelIds))
    }
}
