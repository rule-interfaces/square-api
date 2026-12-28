import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Inventory.PhysicalCounts {
    public struct Item: Sendable {
        package let contract: SquareContracts.API
        package let physicalCountId: String
    }
}

extension Square.Path.Inventory.PhysicalCounts {
    public func callAsFunction(_ physicalCountId: String) -> Square.Path.Inventory.PhysicalCounts.Item { .init(contract: contract, physicalCountId: physicalCountId) }
}

extension Square.Path.Inventory.PhysicalCounts.Item {
    public func get() async throws(Square.Failure) -> Square.RetrieveInventoryPhysicalCountResponse { try await self.contract.inventory.physicalCounts.get(physicalCountId: self.physicalCountId) }
}
