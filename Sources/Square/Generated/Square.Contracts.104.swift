import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Labor {
    public struct ScheduledShifts: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Labor {
    public var scheduledShifts: Square.Path.Labor.ScheduledShifts { .init(contract: contract) }
}

extension Square.Path.Labor.ScheduledShifts {
    public func create(scheduledShift: Square.ScheduledShift, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.CreateScheduledShiftResponse {
        try await self.contract.labor.scheduledShifts.create(SquareContracts2.Labor.ScheduledShifts.Request.Create(scheduledShift: scheduledShift, idempotencyKey: idempotencyKey))
    }
}
