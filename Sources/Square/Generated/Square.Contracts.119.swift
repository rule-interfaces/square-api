import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Labor {
    public struct WorkweekConfig: Sendable {
        package let contract: SquareContracts.API
        package let id: String
    }
}

extension Square.Path.Labor {
    public func workweekConfig(_ id: String) -> Square.Path.Labor.WorkweekConfig { .init(contract: contract, id: id) }
}

extension Square.Path.Labor.WorkweekConfig {
    public func update(workweekConfig: Square.WorkweekConfig) async throws(Square.Failure) -> Square.UpdateWorkweekConfigResponse {
        try await self.contract.labor.workweekConfigs.update(id: self.id, SquareContracts2.Labor.WorkweekConfigs.Request.Update(workweekConfig: workweekConfig))
    }
}
