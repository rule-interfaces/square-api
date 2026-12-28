import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Customer {
    public struct Group: Sendable {
        package let contract: SquareContracts.API
        package let customerId: String
        package let groupId: String
    }
}

extension Square.Path.Customer {
    public func group(_ groupId: String) -> Square.Path.Customer.Group { .init(contract: contract, customerId: customerId, groupId: groupId) }
}

extension Square.Path.Customer.Group {
    public func add() async throws(Square.Failure) -> Square.AddGroupToCustomerResponse { try await self.contract.customers.groups.add(customerId: self.customerId, groupId: self.groupId) }

    public func delete() async throws(Square.Failure) -> Square.RemoveGroupFromCustomerResponse { try await self.contract.customers.groups.delete(customerId: self.customerId, groupId: self.groupId) }
}
