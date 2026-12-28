public import Coder
public import IETF_RFC_3339
public import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Payouts: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var payouts: Square.Path.Payouts { .init(contract: contract) }
}

extension Square.Path.Payouts {
    public func list(
        locationId: String? = nil,
        status: SquareContracts3.Payouts.Request.ListQuery.Status? = nil,
        beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortOrder: SquareContracts3.Payouts.Request.ListQuery.SortOrder? = nil,
        cursor: String? = nil,
        limit: Int64? = nil
    ) async throws(Square.Failure) -> Square.ListPayoutsResponse {
        try await self.contract.payouts.list(
            SquareContracts3.Payouts.Request.ListQuery(locationId: locationId, status: status, beginTime: beginTime, endTime: endTime, sortOrder: sortOrder, cursor: cursor, limit: limit)
        )
    }
}
