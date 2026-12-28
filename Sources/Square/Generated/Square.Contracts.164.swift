public import Coder
public import IETF_RFC_3339
public import JSON
public import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path {
    public struct Refunds: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var refunds: Square.Path.Refunds { .init(contract: contract) }
}

extension Square.Path.Refunds {
    public func list(
        beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortOrder: String? = nil,
        cursor: String? = nil,
        locationId: String? = nil,
        status: String? = nil,
        sourceType: String? = nil,
        limit: Int64? = nil,
        updatedAtBeginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedAtEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortField: SquareContracts3.Refunds.Request.ListQuery.SortField? = nil
    ) async throws(Square.Failure) -> Square.ListPaymentRefundsResponse {
        try await self.contract.refunds.list(
            SquareContracts3.Refunds.Request.ListQuery(
                beginTime: beginTime,
                endTime: endTime,
                sortOrder: sortOrder,
                cursor: cursor,
                locationId: locationId,
                status: status,
                sourceType: sourceType,
                limit: limit,
                updatedAtBeginTime: updatedAtBeginTime,
                updatedAtEndTime: updatedAtEndTime,
                sortField: sortField
            )
        )
    }

    public func create(
        idempotencyKey: String,
        amountMoney: Square.Money,
        appFeeMoney: Square.Money? = nil,
        appFeeAllocations: [JSON]? = nil,
        paymentId: String? = nil,
        destinationId: String? = nil,
        unlinked: Bool? = nil,
        locationId: String? = nil,
        customerId: String? = nil,
        reason: String? = nil,
        paymentVersionToken: String? = nil,
        teamMemberId: String? = nil,
        cashDetails: Square.DestinationDetailsCashRefundDetails? = nil,
        externalDetails: Square.DestinationDetailsExternalRefundDetails? = nil
    ) async throws(Square.Failure) -> Square.RefundPaymentResponse {
        try await self.contract.refunds.create(
            SquareContracts3.Refunds.Request.Create(
                idempotencyKey: idempotencyKey,
                amountMoney: amountMoney,
                appFeeMoney: appFeeMoney,
                appFeeAllocations: appFeeAllocations,
                paymentId: paymentId,
                destinationId: destinationId,
                unlinked: unlinked,
                locationId: locationId,
                customerId: customerId,
                reason: reason,
                paymentVersionToken: paymentVersionToken,
                teamMemberId: teamMemberId,
                cashDetails: cashDetails,
                externalDetails: externalDetails
            )
        )
    }
}
