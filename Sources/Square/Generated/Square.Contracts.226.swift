public import Coder
public import IETF_RFC_3339
public import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Location {
    public struct Transactions: Sendable {
        package let contract: SquareContracts.API
        package let locationId: String
    }
}

extension Square.Path.Location {
    public var transactions: Square.Path.Location.Transactions { .init(contract: contract, locationId: locationId) }
}

extension Square.Path.Location.Transactions {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortOrder: SquareContracts2.Locations.Transactions.Request.ListQuery.SortOrder? = nil,
        cursor: String? = nil
    ) async throws(Square.Failure) -> Square.ListTransactionsResponse {
        try await self.contract.locations.transactions.list(
            locationId: self.locationId,
            SquareContracts2.Locations.Transactions.Request.ListQuery(beginTime: beginTime, endTime: endTime, sortOrder: sortOrder, cursor: cursor)
        )
    }
}
