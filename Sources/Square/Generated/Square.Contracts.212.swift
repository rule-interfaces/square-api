import Square_Contracts_1
public import Square_Types
public import Square_Types_1

extension Square.Path.Customer {
    public struct Card: Sendable {
        package let contract: SquareContracts.API
        package let customerId: String
        package let cardId: String
    }
}

extension Square.Path.Customer {
    public func card(_ cardId: String) -> Square.Path.Customer.Card { .init(contract: contract, customerId: customerId, cardId: cardId) }
}

extension Square.Path.Customer.Card {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Square.Failure) -> Square.DeleteCustomerCardResponse { try await self.contract.customers.cards.delete(customerId: self.customerId, cardId: self.cardId) }
}
