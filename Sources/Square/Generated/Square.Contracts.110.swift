import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Labor {
    public struct Timecards: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Labor {
    public var timecards: Square.Path.Labor.Timecards { .init(contract: contract) }
}

extension Square.Path.Labor.Timecards {
    public func create(timecard: Square.Timecard, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.CreateTimecardResponse {
        try await self.contract.labor.timecards.create(SquareContracts2.Labor.Timecards.Request.Create(timecard: timecard, idempotencyKey: idempotencyKey))
    }
}
