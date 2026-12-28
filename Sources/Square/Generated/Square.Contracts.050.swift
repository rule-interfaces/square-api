import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Customers {
    public struct BulkDelete: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Customers {
    public var bulkDelete: Square.Path.Customers.BulkDelete { .init(contract: contract) }
}

extension Square.Path.Customers.BulkDelete {
    public func create(customerIds: [String]) async throws(Square.Failure) -> Square.BulkDeleteCustomersResponse {
        try await self.contract.customers.bulkDelete.create(SquareContracts1.Customers.BulkDelete.Request.Create(customerIds: customerIds))
    }
}
