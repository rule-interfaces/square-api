import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Labor {
    public struct Shifts: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Labor {
    public var shifts: Square.Path.Labor.Shifts { .init(contract: contract) }
}

extension Square.Path.Labor.Shifts {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(shift: Square.Shift, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.CreateShiftResponse {
        try await self.contract.labor.shifts.create(SquareContracts2.Labor.Shifts.Request.Create(shift: shift, idempotencyKey: idempotencyKey))
    }
}
