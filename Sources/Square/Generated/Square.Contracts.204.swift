import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Card: Sendable {
        package let contract: SquareContracts.API
        package let cardId: String
    }
}

extension Square.Path {
    public func card(_ cardId: String) -> Square.Path.Card { .init(contract: contract, cardId: cardId) }
}

extension Square.Path.Card {
    public func get() async throws(Square.Failure) -> Square.RetrieveCardResponse { try await self.contract.cards.get(cardId: self.cardId) }

    public func disable() async throws(Square.Failure) -> Square.DisableCardResponse { try await self.contract.cards.disable(cardId: self.cardId) }
}
