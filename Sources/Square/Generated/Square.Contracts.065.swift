public import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Disputes: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var disputes: Square.Path.Disputes { .init(contract: contract) }
}

extension Square.Path.Disputes {
    public func list(cursor: String? = nil, states: SquareContracts1.Disputes.Request.ListQuery.States? = nil, locationId: String? = nil) async throws(Square.Failure) -> Square.ListDisputesResponse {
        try await self.contract.disputes.list(SquareContracts1.Disputes.Request.ListQuery(cursor: cursor, states: states, locationId: locationId))
    }
}
