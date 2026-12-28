import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Customers {
    public struct Groups: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Customers {
    public var groups: Square.Path.Customers.Groups { .init(contract: contract) }
}

extension Square.Path.Customers.Groups {
    public func list(cursor: String? = nil, limit: Int64? = nil) async throws(Square.Failure) -> Square.ListCustomerGroupsResponse {
        try await self.contract.customers.groups.list(SquareContracts1.Customers.Groups.Request.ListQuery(cursor: cursor, limit: limit))
    }

    public func create(group: Square.CustomerGroup, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.CreateCustomerGroupResponse {
        try await self.contract.customers.groups.create(SquareContracts1.Customers.Groups.Request.Create(group: group, idempotencyKey: idempotencyKey))
    }
}
