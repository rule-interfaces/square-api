import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct TeamMembers: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var teamMembers: Square.Path.TeamMembers { .init(contract: contract) }
}

extension Square.Path.TeamMembers {
    public func create(idempotencyKey: String? = nil, teamMember: Square.TeamMember? = nil) async throws(Square.Failure) -> Square.CreateTeamMemberResponse {
        try await self.contract.teamMembers.create(SquareContracts3.TeamMembers.Request.Create(idempotencyKey: idempotencyKey, teamMember: teamMember))
    }
}
