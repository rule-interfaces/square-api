import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path {
    public struct GiftCards: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var giftCards: Square.Path.GiftCards { .init(contract: contract) }
}

extension Square.Path.GiftCards {
    public func list(type: String? = nil, state: String? = nil, limit: Int64? = nil, cursor: String? = nil, customerId: String? = nil) async throws(Square.Failure) -> Square.ListGiftCardsResponse {
        try await self.contract.giftCards.list(SquareContracts2.GiftCards.Request.ListQuery(type: type, state: state, limit: limit, cursor: cursor, customerId: customerId))
    }

    public func create(idempotencyKey: String, locationId: String, giftCard: Square.GiftCard) async throws(Square.Failure) -> Square.CreateGiftCardResponse {
        try await self.contract.giftCards.create(SquareContracts2.GiftCards.Request.Create(idempotencyKey: idempotencyKey, locationId: locationId, giftCard: giftCard))
    }
}
