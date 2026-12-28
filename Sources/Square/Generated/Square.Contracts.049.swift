import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Customers {
    public struct BulkCreate: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Customers {
    public var bulkCreate: Square.Path.Customers.BulkCreate { .init(contract: contract) }
}

extension Square.Path.Customers.BulkCreate {
    public func create(customers: [String: Square.BulkCreateCustomerData]) async throws(Square.Failure) -> Square.BulkCreateCustomersResponse {
        try await self.contract.customers.bulkCreate.create(SquareContracts1.Customers.BulkCreate.Request.Create(customers: customers))
    }
}
