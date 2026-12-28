import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Order {
    public struct CustomAttribute: Sendable {
        package let contract: SquareContracts.API
        package let orderId: String
        package let customAttributeKey: String
    }
}

extension Square.Path.Order {
    public func customAttribute(_ customAttributeKey: String) -> Square.Path.Order.CustomAttribute { .init(contract: contract, orderId: orderId, customAttributeKey: customAttributeKey) }
}

extension Square.Path.Order.CustomAttribute {
    public func get(version: Int64? = nil, withDefinition: Bool? = nil) async throws(Square.Failure) -> Square.RetrieveOrderCustomAttributeResponse {
        try await self.contract.orders.customAttributes.get(
            orderId: self.orderId,
            customAttributeKey: self.customAttributeKey,
            SquareContracts3.Orders.CustomAttributes.Request.GetQuery(version: version, withDefinition: withDefinition)
        )
    }

    public func upsert(customAttribute: Square.CustomAttribute, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.UpsertOrderCustomAttributeResponse {
        try await self.contract.orders.customAttributes.upsert(
            orderId: self.orderId,
            customAttributeKey: self.customAttributeKey,
            SquareContracts3.Orders.CustomAttributes.Request.Upsert(customAttribute: customAttribute, idempotencyKey: idempotencyKey)
        )
    }

    public func delete() async throws(Square.Failure) -> Square.DeleteOrderCustomAttributeResponse {
        try await self.contract.orders.customAttributes.delete(orderId: self.orderId, customAttributeKey: self.customAttributeKey)
    }
}
