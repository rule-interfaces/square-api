import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Inventory.PhysicalCount {
    public struct Item: Sendable {
        package let contract: SquareContracts.API
        package let physicalCountId: String
    }
}

extension Square.Path.Inventory.PhysicalCount {
    public func callAsFunction(_ physicalCountId: String) -> Square.Path.Inventory.PhysicalCount.Item { .init(contract: contract, physicalCountId: physicalCountId) }
}

extension Square.Path.Inventory.PhysicalCount.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Square.Failure) -> Square.RetrieveInventoryPhysicalCountResponse { try await self.contract.inventory.physicalCount.get(physicalCountId: self.physicalCountId) }
}
