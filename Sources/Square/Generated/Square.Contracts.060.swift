import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Customers {
    public struct Group: Sendable {
        package let contract: SquareContracts.API
        package let groupId: String
    }
}

extension Square.Path.Customers {
    public func group(_ groupId: String) -> Square.Path.Customers.Group { .init(contract: contract, groupId: groupId) }
}

extension Square.Path.Customers.Group {
    public func get() async throws(Square.Failure) -> Square.RetrieveCustomerGroupResponse { try await self.contract.customers.groups.get(groupId: self.groupId) }

    public func update(group: Square.CustomerGroup) async throws(Square.Failure) -> Square.UpdateCustomerGroupResponse {
        try await self.contract.customers.groups.update(groupId: self.groupId, SquareContracts1.Customers.Groups.Request.Update(group: group))
    }

    public func delete() async throws(Square.Failure) -> Square.DeleteCustomerGroupResponse { try await self.contract.customers.groups.delete(groupId: self.groupId) }
}
