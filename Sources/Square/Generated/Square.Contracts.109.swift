import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Labor {
    public struct TeamMemberWages: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Labor {
    public var teamMemberWages: Square.Path.Labor.TeamMemberWages { .init(contract: contract) }
}

extension Square.Path.Labor.TeamMemberWages {
    public func list(teamMemberId: String? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Square.Failure) -> Square.ListTeamMemberWagesResponse {
        try await self.contract.labor.teamMemberWages.list(SquareContracts2.Labor.TeamMemberWages.Request.ListQuery(teamMemberId: teamMemberId, limit: limit, cursor: cursor))
    }
}
