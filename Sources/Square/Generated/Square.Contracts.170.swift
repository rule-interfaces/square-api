import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.TeamMembers {
    public struct BulkCreate: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.TeamMembers {
    public var bulkCreate: Square.Path.TeamMembers.BulkCreate { .init(contract: contract) }
}

extension Square.Path.TeamMembers.BulkCreate {
    public func create(teamMembers: [String: Square.CreateTeamMemberRequest]) async throws(Square.Failure) -> Square.BulkCreateTeamMembersResponse {
        try await self.contract.teamMembers.bulkCreate.create(SquareContracts3.TeamMembers.BulkCreate.Request.Create(teamMembers: teamMembers))
    }
}
