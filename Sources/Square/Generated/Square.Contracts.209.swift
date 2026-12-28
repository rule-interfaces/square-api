import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Customer {
    public struct Cards: Sendable {
        package let contract: SquareContracts.API
        package let customerId: String
    }
}

extension Square.Path.Customer {
    public var cards: Square.Path.Customer.Cards { .init(contract: contract, customerId: customerId) }
}

extension Square.Path.Customer.Cards {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        cardNonce: String,
        billingAddress: Square.Address? = nil,
        cardholderName: String? = nil,
        verificationToken: String? = nil
    ) async throws(Square.Failure) -> Square.CreateCustomerCardResponse {
        try await self.contract.customers.cards.create(
            customerId: self.customerId,
            SquareContracts1.Customers.Cards.Request.Create(cardNonce: cardNonce, billingAddress: billingAddress, cardholderName: cardholderName, verificationToken: verificationToken)
        )
    }
}
