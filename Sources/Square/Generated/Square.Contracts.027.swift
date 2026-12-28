public import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path {
    public struct Cards: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var cards: Square.Path.Cards { .init(contract: contract) }
}

extension Square.Path.Cards {
    public func list(
        cursor: String? = nil,
        customerId: String? = nil,
        includeDisabled: Bool? = nil,
        referenceId: String? = nil,
        sortOrder: SquareContracts1.Cards.Request.ListQuery.SortOrder? = nil
    ) async throws(Square.Failure) -> Square.ListCardsResponse {
        try await self.contract.cards.list(
            SquareContracts1.Cards.Request.ListQuery(cursor: cursor, customerId: customerId, includeDisabled: includeDisabled, referenceId: referenceId, sortOrder: sortOrder)
        )
    }

    public func create(idempotencyKey: String, sourceId: String, card: Square.Card, verificationToken: String? = nil) async throws(Square.Failure) -> Square.CreateCardResponse {
        try await self.contract.cards.create(SquareContracts1.Cards.Request.Create(idempotencyKey: idempotencyKey, sourceId: sourceId, card: card, verificationToken: verificationToken))
    }
}
