import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Orders.CustomAttributes {
    public struct BulkDelete: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Orders.CustomAttributes {
    public var bulkDelete: Square.Path.Orders.CustomAttributes.BulkDelete { .init(contract: contract) }
}

extension Square.Path.Orders.CustomAttributes.BulkDelete {
    public func create(values: [String: Square.BulkDeleteOrderCustomAttributesRequestDeleteCustomAttribute]) async throws(Square.Failure) -> Square.BulkDeleteOrderCustomAttributesResponse {
        try await self.contract.orders.customAttributes.bulkDelete.create(SquareContracts3.Orders.CustomAttributes.BulkDelete.Request.Create(values: values))
    }
}
