import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Location {
    public struct Transaction: Sendable {
        package let contract: SquareContracts.API
        package let locationId: String
        package let transactionId: String
    }
}

extension Square.Path.Location {
    public func transaction(_ transactionId: String) -> Square.Path.Location.Transaction { .init(contract: contract, locationId: locationId, transactionId: transactionId) }
}

extension Square.Path.Location.Transaction {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Square.Failure) -> Square.RetrieveTransactionResponse {
        try await self.contract.locations.transactions.get(locationId: self.locationId, transactionId: self.transactionId)
    }
}
