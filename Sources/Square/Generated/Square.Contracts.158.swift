import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Orders.CustomAttributes {
    public struct BulkUpsert: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Orders.CustomAttributes {
    public var bulkUpsert: Square.Path.Orders.CustomAttributes.BulkUpsert { .init(contract: contract) }
}

extension Square.Path.Orders.CustomAttributes.BulkUpsert {
    public func create(values: [String: Square.BulkUpsertOrderCustomAttributesRequestUpsertCustomAttribute]) async throws(Square.Failure) -> Square.BulkUpsertOrderCustomAttributesResponse {
        try await self.contract.orders.customAttributes.bulkUpsert.create(SquareContracts3.Orders.CustomAttributes.BulkUpsert.Request.Create(values: values))
    }
}
