import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Labor {
    public struct Shift: Sendable {
        package let contract: SquareContracts.API
        package let id: String
    }
}

extension Square.Path.Labor {
    public func shift(_ id: String) -> Square.Path.Labor.Shift { .init(contract: contract, id: id) }
}

extension Square.Path.Labor.Shift {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Square.Failure) -> Square.GetShiftResponse { try await self.contract.labor.shifts.get(id: self.id) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(shift: Square.Shift) async throws(Square.Failure) -> Square.UpdateShiftResponse {
        try await self.contract.labor.shifts.update(id: self.id, SquareContracts2.Labor.Shifts.Request.Update(shift: shift))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Square.Failure) -> Square.DeleteShiftResponse { try await self.contract.labor.shifts.delete(id: self.id) }
}
