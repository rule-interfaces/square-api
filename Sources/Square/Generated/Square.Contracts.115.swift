public import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Labor {
    public struct ScheduledShift: Sendable {
        package let contract: SquareContracts.API
        package let id: String
    }
}

extension Square.Path.Labor {
    public func scheduledShift(_ id: String) -> Square.Path.Labor.ScheduledShift { .init(contract: contract, id: id) }
}

extension Square.Path.Labor.ScheduledShift {
    public func get() async throws(Square.Failure) -> Square.RetrieveScheduledShiftResponse { try await self.contract.labor.scheduledShifts.get(id: self.id) }

    public func update(scheduledShift: Square.ScheduledShift) async throws(Square.Failure) -> Square.UpdateScheduledShiftResponse {
        try await self.contract.labor.scheduledShifts.update(id: self.id, SquareContracts2.Labor.ScheduledShifts.Request.Update(scheduledShift: scheduledShift))
    }

    public func publish(
        idempotencyKey: String,
        version: Int64? = nil,
        scheduledShiftNotificationAudience: SquareContracts2.Labor.ScheduledShifts.Request.Publish.ScheduledShiftNotificationAudience? = nil
    ) async throws(Square.Failure) -> Square.PublishScheduledShiftResponse {
        try await self.contract.labor.scheduledShifts.publish(
            id: self.id,
            SquareContracts2.Labor.ScheduledShifts.Request.Publish(idempotencyKey: idempotencyKey, version: version, scheduledShiftNotificationAudience: scheduledShiftNotificationAudience)
        )
    }
}
