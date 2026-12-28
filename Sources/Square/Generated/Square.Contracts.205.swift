import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Channel: Sendable {
        package let contract: SquareContracts.API
        package let channelId: String
    }
}

extension Square.Path {
    public func channel(_ channelId: String) -> Square.Path.Channel { .init(contract: contract, channelId: channelId) }
}

extension Square.Path.Channel {
    public func get() async throws(Square.Failure) -> Square.RetrieveChannelResponse { try await self.contract.channels.get(channelId: self.channelId) }
}
