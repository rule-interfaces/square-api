public import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Labor.ScheduledShifts {
    public struct BulkPublish: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Labor.ScheduledShifts {
    public var bulkPublish: Square.Path.Labor.ScheduledShifts.BulkPublish { .init(contract: contract) }
}

extension Square.Path.Labor.ScheduledShifts.BulkPublish {
    public func create(
        scheduledShifts: [String: Square.BulkPublishScheduledShiftsData],
        scheduledShiftNotificationAudience: SquareContracts2.Labor.ScheduledShifts.BulkPublish.Request.Create.ScheduledShiftNotificationAudience? = nil
    ) async throws(Square.Failure) -> Square.BulkPublishScheduledShiftsResponse {
        try await self.contract.labor.scheduledShifts.bulkPublish.create(
            SquareContracts2.Labor.ScheduledShifts.BulkPublish.Request.Create(scheduledShifts: scheduledShifts, scheduledShiftNotificationAudience: scheduledShiftNotificationAudience)
        )
    }
}
