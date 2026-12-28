import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct GiftCard: Sendable {
        package let contract: SquareContracts.API
        package let giftCardId: String
    }
}

extension Square.Path {
    public func giftCard(_ giftCardId: String) -> Square.Path.GiftCard { .init(contract: contract, giftCardId: giftCardId) }
}

extension Square.Path.GiftCard {
    public func linkCustomer(customerId: String) async throws(Square.Failure) -> Square.LinkCustomerToGiftCardResponse {
        try await self.contract.giftCards.linkCustomer(giftCardId: self.giftCardId, SquareContracts2.GiftCards.Request.LinkCustomer(customerId: customerId))
    }

    public func unlinkCustomer(customerId: String) async throws(Square.Failure) -> Square.UnlinkCustomerFromGiftCardResponse {
        try await self.contract.giftCards.unlinkCustomer(giftCardId: self.giftCardId, SquareContracts2.GiftCards.Request.UnlinkCustomer(customerId: customerId))
    }

    public func get() async throws(Square.Failure) -> Square.RetrieveGiftCardResponse { try await self.contract.giftCards.get(giftCardId: self.giftCardId) }
}
