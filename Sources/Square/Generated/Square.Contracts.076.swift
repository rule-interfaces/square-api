import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Inventory {
    public struct AdjustmentReasons: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Inventory {
    public var adjustmentReasons: Square.Path.Inventory.AdjustmentReasons { .init(contract: contract) }
}

extension Square.Path.Inventory.AdjustmentReasons {
    public func list(includeDeleted: Bool? = nil, includeSystemCodes: Bool? = nil) async throws(Square.Failure) -> Square.ListInventoryAdjustmentReasonsResponse {
        try await self.contract.inventory.adjustmentReasons.list(SquareContracts2.Inventory.AdjustmentReasons.Request.ListQuery(includeDeleted: includeDeleted, includeSystemCodes: includeSystemCodes))
    }
}
