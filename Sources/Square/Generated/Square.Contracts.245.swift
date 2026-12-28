import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct TeamMember: Sendable {
        package let contract: SquareContracts.API
        package let teamMemberId: String
    }
}

extension Square.Path {
    public func teamMember(_ teamMemberId: String) -> Square.Path.TeamMember { .init(contract: contract, teamMemberId: teamMemberId) }
}

extension Square.Path.TeamMember {
    public func get() async throws(Square.Failure) -> Square.RetrieveTeamMemberResponse { try await self.contract.teamMembers.get(teamMemberId: self.teamMemberId) }

    public func update(teamMember: Square.TeamMember? = nil) async throws(Square.Failure) -> Square.UpdateTeamMemberResponse {
        try await self.contract.teamMembers.update(teamMemberId: self.teamMemberId, SquareContracts3.TeamMembers.Request.Update(teamMember: teamMember))
    }
}
