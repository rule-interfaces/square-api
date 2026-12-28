import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.OnlineCheckout {
    public struct PaymentLinks: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.OnlineCheckout {
    public var paymentLinks: Square.Path.OnlineCheckout.PaymentLinks { .init(contract: contract) }
}

extension Square.Path.OnlineCheckout.PaymentLinks {
    public func list(cursor: String? = nil, limit: Int64? = nil) async throws(Square.Failure) -> Square.ListPaymentLinksResponse {
        try await self.contract.onlineCheckout.paymentLinks.list(SquareContracts3.OnlineCheckout.PaymentLinks.Request.ListQuery(cursor: cursor, limit: limit))
    }

    public func create(
        idempotencyKey: String? = nil,
        description: String? = nil,
        quickPay: Square.QuickPay? = nil,
        order: Square.Order? = nil,
        checkoutOptions: Square.CheckoutOptions? = nil,
        prePopulatedData: Square.PrePopulatedData? = nil,
        paymentNote: String? = nil
    ) async throws(Square.Failure) -> Square.CreatePaymentLinkResponse {
        try await self.contract.onlineCheckout.paymentLinks.create(
            SquareContracts3.OnlineCheckout.PaymentLinks.Request.Create(
                idempotencyKey: idempotencyKey,
                description: description,
                quickPay: quickPay,
                order: order,
                checkoutOptions: checkoutOptions,
                prePopulatedData: prePopulatedData,
                paymentNote: paymentNote
            )
        )
    }
}
