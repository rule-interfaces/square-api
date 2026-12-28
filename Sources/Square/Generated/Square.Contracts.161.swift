public import Coder
public import IETF_RFC_3339
public import JSON
public import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path {
    public struct Payments: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var payments: Square.Path.Payments { .init(contract: contract) }
}

extension Square.Path.Payments {
    public func list(
        beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortOrder: String? = nil,
        cursor: String? = nil,
        locationId: String? = nil,
        total: Int64? = nil,
        last4: String? = nil,
        cardBrand: String? = nil,
        limit: Int64? = nil,
        isOfflinePayment: Bool? = nil,
        offlineBeginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        offlineEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedAtBeginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedAtEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortField: SquareContracts3.Payments.Request.ListQuery.SortField? = nil
    ) async throws(Square.Failure) -> Square.ListPaymentsResponse {
        try await self.contract.payments.list(
            SquareContracts3.Payments.Request.ListQuery(
                beginTime: beginTime,
                endTime: endTime,
                sortOrder: sortOrder,
                cursor: cursor,
                locationId: locationId,
                total: total,
                last4: last4,
                cardBrand: cardBrand,
                limit: limit,
                isOfflinePayment: isOfflinePayment,
                offlineBeginTime: offlineBeginTime,
                offlineEndTime: offlineEndTime,
                updatedAtBeginTime: updatedAtBeginTime,
                updatedAtEndTime: updatedAtEndTime,
                sortField: sortField
            )
        )
    }

    public func create(
        sourceId: String,
        idempotencyKey: String,
        amountMoney: Square.Money? = nil,
        tipMoney: Square.Money? = nil,
        appFeeMoney: Square.Money? = nil,
        appFeeAllocations: [JSON]? = nil,
        delayDuration: String? = nil,
        delayAction: String? = nil,
        autocomplete: Bool? = nil,
        orderId: String? = nil,
        customerId: String? = nil,
        locationId: String? = nil,
        teamMemberId: String? = nil,
        referenceId: String? = nil,
        verificationToken: String? = nil,
        acceptPartialAuthorization: Bool? = nil,
        buyerEmailAddress: String? = nil,
        buyerPhoneNumber: String? = nil,
        billingAddress: Square.Address? = nil,
        shippingAddress: Square.Address? = nil,
        note: String? = nil,
        statementDescriptionIdentifier: String? = nil,
        cashDetails: Square.CashPaymentDetails? = nil,
        externalDetails: Square.ExternalPaymentDetails? = nil,
        customerDetails: Square.CustomerDetails? = nil,
        offlinePaymentDetails: Square.OfflinePaymentDetails? = nil
    ) async throws(Square.Failure) -> Square.CreatePaymentResponse {
        try await self.contract.payments.create(
            SquareContracts3.Payments.Request.Create(
                sourceId: sourceId,
                idempotencyKey: idempotencyKey,
                amountMoney: amountMoney,
                tipMoney: tipMoney,
                appFeeMoney: appFeeMoney,
                appFeeAllocations: appFeeAllocations,
                delayDuration: delayDuration,
                delayAction: delayAction,
                autocomplete: autocomplete,
                orderId: orderId,
                customerId: customerId,
                locationId: locationId,
                teamMemberId: teamMemberId,
                referenceId: referenceId,
                verificationToken: verificationToken,
                acceptPartialAuthorization: acceptPartialAuthorization,
                buyerEmailAddress: buyerEmailAddress,
                buyerPhoneNumber: buyerPhoneNumber,
                billingAddress: billingAddress,
                shippingAddress: shippingAddress,
                note: note,
                statementDescriptionIdentifier: statementDescriptionIdentifier,
                cashDetails: cashDetails,
                externalDetails: externalDetails,
                customerDetails: customerDetails,
                offlinePaymentDetails: offlinePaymentDetails
            )
        )
    }
}
