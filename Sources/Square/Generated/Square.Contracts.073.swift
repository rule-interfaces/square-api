import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.GiftCards {
    public struct FromGan: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.GiftCards {
    public var fromGan: Square.Path.GiftCards.FromGan { .init(contract: contract) }
}

extension Square.Path.GiftCards.FromGan {
    public func create(gan: String) async throws(Square.Failure) -> Square.RetrieveGiftCardFromGANResponse {
        try await self.contract.giftCards.fromGan.create(SquareContracts2.GiftCards.FromGan.Request.Create(gan: gan))
    }
}
