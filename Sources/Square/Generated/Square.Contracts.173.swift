import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.TeamMembers {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.TeamMembers {
    public var search: Square.Path.TeamMembers.Search { .init(contract: contract) }
}

extension Square.Path.TeamMembers.Search {
    public func create(query: Square.SearchTeamMembersQuery? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Square.Failure) -> Square.SearchTeamMembersResponse {
        try await self.contract.teamMembers.search.create(SquareContracts3.TeamMembers.Search.Request.Create(query: query, limit: limit, cursor: cursor))
    }
}
