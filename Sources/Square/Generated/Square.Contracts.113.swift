import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Labor {
    public struct BreakType: Sendable {
        package let contract: SquareContracts.API
        package let id: String
    }
}

extension Square.Path.Labor {
    public func breakType(_ id: String) -> Square.Path.Labor.BreakType { .init(contract: contract, id: id) }
}

extension Square.Path.Labor.BreakType {
    public func get() async throws(Square.Failure) -> Square.GetBreakTypeResponse { try await self.contract.labor.breakTypes.get(id: self.id) }

    public func update(breakType: Square.BreakType) async throws(Square.Failure) -> Square.UpdateBreakTypeResponse {
        try await self.contract.labor.breakTypes.update(id: self.id, SquareContracts2.Labor.BreakTypes.Request.Update(breakType: breakType))
    }

    public func delete() async throws(Square.Failure) -> Square.DeleteBreakTypeResponse { try await self.contract.labor.breakTypes.delete(id: self.id) }
}
