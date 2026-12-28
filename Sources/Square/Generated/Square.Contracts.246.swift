import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.TeamMember {
    public struct WageSetting: Sendable {
        package let contract: SquareContracts.API
        package let teamMemberId: String
    }
}

extension Square.Path.TeamMember {
    public var wageSetting: Square.Path.TeamMember.WageSetting { .init(contract: contract, teamMemberId: teamMemberId) }
}

extension Square.Path.TeamMember.WageSetting {
    public func get() async throws(Square.Failure) -> Square.RetrieveWageSettingResponse { try await self.contract.teamMembers.wageSetting.get(teamMemberId: self.teamMemberId) }

    public func replace(wageSetting: Square.WageSetting) async throws(Square.Failure) -> Square.UpdateWageSettingResponse {
        try await self.contract.teamMembers.wageSetting.replace(teamMemberId: self.teamMemberId, SquareContracts3.TeamMembers.WageSetting.Request.Replace(wageSetting: wageSetting))
    }
}
