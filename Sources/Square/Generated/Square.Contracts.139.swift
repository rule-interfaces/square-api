import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Merchants: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var merchants: Square.Path.Merchants { .init(contract: contract) }
}

extension Square.Path.Merchants {
    public func list(cursor: Int64? = nil) async throws(Square.Failure) -> Square.ListMerchantsResponse {
        try await self.contract.merchants.list(SquareContracts2.Merchants.Request.ListQuery(cursor: cursor))
    }
}
