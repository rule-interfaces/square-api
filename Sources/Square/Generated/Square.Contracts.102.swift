import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Labor {
    public struct BreakTypes: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Labor {
    public var breakTypes: Square.Path.Labor.BreakTypes { .init(contract: contract) }
}

extension Square.Path.Labor.BreakTypes {
    public func list(locationId: String? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Square.Failure) -> Square.ListBreakTypesResponse {
        try await self.contract.labor.breakTypes.list(SquareContracts2.Labor.BreakTypes.Request.ListQuery(locationId: locationId, limit: limit, cursor: cursor))
    }

    public func create(breakType: Square.BreakType, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.CreateBreakTypeResponse {
        try await self.contract.labor.breakTypes.create(SquareContracts2.Labor.BreakTypes.Request.Create(breakType: breakType, idempotencyKey: idempotencyKey))
    }
}
