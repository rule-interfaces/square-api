import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.OnlineCheckout {
    public struct PaymentLink: Sendable {
        package let contract: SquareContracts.API
        package let id: String
    }
}

extension Square.Path.OnlineCheckout {
    public func paymentLink(_ id: String) -> Square.Path.OnlineCheckout.PaymentLink { .init(contract: contract, id: id) }
}

extension Square.Path.OnlineCheckout.PaymentLink {
    public func get() async throws(Square.Failure) -> Square.RetrievePaymentLinkResponse { try await self.contract.onlineCheckout.paymentLinks.get(id: self.id) }

    public func update(paymentLink: Square.PaymentLink) async throws(Square.Failure) -> Square.UpdatePaymentLinkResponse {
        try await self.contract.onlineCheckout.paymentLinks.update(id: self.id, SquareContracts3.OnlineCheckout.PaymentLinks.Request.Update(paymentLink: paymentLink))
    }

    public func delete() async throws(Square.Failure) -> Square.DeletePaymentLinkResponse { try await self.contract.onlineCheckout.paymentLinks.delete(id: self.id) }
}
