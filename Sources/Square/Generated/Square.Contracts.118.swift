import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Labor {
    public struct Timecard: Sendable {
        package let contract: SquareContracts.API
        package let id: String
    }
}

extension Square.Path.Labor {
    public func timecard(_ id: String) -> Square.Path.Labor.Timecard { .init(contract: contract, id: id) }
}

extension Square.Path.Labor.Timecard {
    public func get() async throws(Square.Failure) -> Square.RetrieveTimecardResponse { try await self.contract.labor.timecards.get(id: self.id) }

    public func update(timecard: Square.Timecard) async throws(Square.Failure) -> Square.UpdateTimecardResponse {
        try await self.contract.labor.timecards.update(id: self.id, SquareContracts2.Labor.Timecards.Request.Update(timecard: timecard))
    }

    public func delete() async throws(Square.Failure) -> Square.DeleteTimecardResponse { try await self.contract.labor.timecards.delete(id: self.id) }
}
