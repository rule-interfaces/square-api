import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Customers {
    public struct BulkUpdate: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Customers {
    public var bulkUpdate: Square.Path.Customers.BulkUpdate { .init(contract: contract) }
}

extension Square.Path.Customers.BulkUpdate {
    public func create(customers: [String: Square.BulkUpdateCustomerData]) async throws(Square.Failure) -> Square.BulkUpdateCustomersResponse {
        try await self.contract.customers.bulkUpdate.create(SquareContracts1.Customers.BulkUpdate.Request.Create(customers: customers))
    }
}
