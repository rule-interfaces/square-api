public import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Payout {
    public struct PayoutEntries: Sendable {
        package let contract: SquareContracts.API
        package let payoutId: String
    }
}

extension Square.Path.Payout {
    public var payoutEntries: Square.Path.Payout.PayoutEntries { .init(contract: contract, payoutId: payoutId) }
}

extension Square.Path.Payout.PayoutEntries {
    public func list(
        sortOrder: SquareContracts3.Payouts.PayoutEntries.Request.ListQuery.SortOrder? = nil,
        cursor: String? = nil,
        limit: Int64? = nil
    ) async throws(Square.Failure) -> Square.ListPayoutEntriesResponse {
        try await self.contract.payouts.payoutEntries.list(payoutId: self.payoutId, SquareContracts3.Payouts.PayoutEntries.Request.ListQuery(sortOrder: sortOrder, cursor: cursor, limit: limit))
    }
}
