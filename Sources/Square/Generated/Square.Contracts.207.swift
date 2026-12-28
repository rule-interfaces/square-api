import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Customer {
    public struct CustomAttributes: Sendable {
        package let contract: SquareContracts.API
        package let customerId: String
    }
}

extension Square.Path.Customer {
    public var customAttributes: Square.Path.Customer.CustomAttributes { .init(contract: contract, customerId: customerId) }
}

extension Square.Path.Customer.CustomAttributes {
    public func list(limit: Int64? = nil, cursor: String? = nil, withDefinitions: Bool? = nil) async throws(Square.Failure) -> Square.ListCustomerCustomAttributesResponse {
        try await self.contract.customers.customAttributes.list(
            customerId: self.customerId,
            SquareContracts1.Customers.CustomAttributes.Request.ListQuery(limit: limit, cursor: cursor, withDefinitions: withDefinitions)
        )
    }
}
