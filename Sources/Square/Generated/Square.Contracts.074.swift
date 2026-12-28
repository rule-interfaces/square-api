import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.GiftCards {
    public struct FromNonce: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.GiftCards {
    public var fromNonce: Square.Path.GiftCards.FromNonce { .init(contract: contract) }
}

extension Square.Path.GiftCards.FromNonce {
    public func create(nonce: String) async throws(Square.Failure) -> Square.RetrieveGiftCardFromNonceResponse {
        try await self.contract.giftCards.fromNonce.create(SquareContracts2.GiftCards.FromNonce.Request.Create(nonce: nonce))
    }
}
