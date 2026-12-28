import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Labor {
    public struct WorkweekConfigs: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Labor {
    public var workweekConfigs: Square.Path.Labor.WorkweekConfigs { .init(contract: contract) }
}

extension Square.Path.Labor.WorkweekConfigs {
    public func list(limit: Int64? = nil, cursor: String? = nil) async throws(Square.Failure) -> Square.ListWorkweekConfigsResponse {
        try await self.contract.labor.workweekConfigs.list(SquareContracts2.Labor.WorkweekConfigs.Request.ListQuery(limit: limit, cursor: cursor))
    }
}
