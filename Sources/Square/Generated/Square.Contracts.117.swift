import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Labor {
    public struct TeamMemberWage: Sendable {
        package let contract: SquareContracts.API
        package let id: String
    }
}

extension Square.Path.Labor {
    public func teamMemberWage(_ id: String) -> Square.Path.Labor.TeamMemberWage { .init(contract: contract, id: id) }
}

extension Square.Path.Labor.TeamMemberWage {
    public func get() async throws(Square.Failure) -> Square.GetTeamMemberWageResponse { try await self.contract.labor.teamMemberWages.get(id: self.id) }
}
