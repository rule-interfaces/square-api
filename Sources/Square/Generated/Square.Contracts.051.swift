import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Customers {
    public struct BulkRetrieve: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Customers {
    public var bulkRetrieve: Square.Path.Customers.BulkRetrieve { .init(contract: contract) }
}

extension Square.Path.Customers.BulkRetrieve {
    public func create(customerIds: [String]) async throws(Square.Failure) -> Square.BulkRetrieveCustomersResponse {
        try await self.contract.customers.bulkRetrieve.create(SquareContracts1.Customers.BulkRetrieve.Request.Create(customerIds: customerIds))
    }
}
