import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.TeamMembers {
    public struct BulkUpdate: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.TeamMembers {
    public var bulkUpdate: Square.Path.TeamMembers.BulkUpdate { .init(contract: contract) }
}

extension Square.Path.TeamMembers.BulkUpdate {
    public func create(teamMembers: [String: Square.UpdateTeamMemberRequest]) async throws(Square.Failure) -> Square.BulkUpdateTeamMembersResponse {
        try await self.contract.teamMembers.bulkUpdate.create(SquareContracts3.TeamMembers.BulkUpdate.Request.Create(teamMembers: teamMembers))
    }
}
