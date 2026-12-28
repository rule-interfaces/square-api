import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.TransferOrders {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.TransferOrders {
    public var search: Square.Path.TransferOrders.Search { .init(contract: contract) }
}

extension Square.Path.TransferOrders.Search {
    public func create(query: Square.TransferOrderQuery? = nil, cursor: String? = nil, limit: Int64? = nil) async throws(Square.Failure) -> Square.SearchTransferOrdersResponse {
        try await self.contract.transferOrders.search.create(SquareContracts3.TransferOrders.Search.Request.Create(query: query, cursor: cursor, limit: limit))
    }
}
