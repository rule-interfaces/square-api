import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Webhooks {
    public struct Subscription: Sendable {
        package let contract: SquareContracts.API
        package let subscriptionId: String
    }
}

extension Square.Path.Webhooks {
    public func subscription(_ subscriptionId: String) -> Square.Path.Webhooks.Subscription { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Square.Path.Webhooks.Subscription {
    public func get() async throws(Square.Failure) -> Square.RetrieveWebhookSubscriptionResponse { try await self.contract.webhooks.subscriptions.get(subscriptionId: self.subscriptionId) }

    public func update(subscription: Square.WebhookSubscription? = nil) async throws(Square.Failure) -> Square.UpdateWebhookSubscriptionResponse {
        try await self.contract.webhooks.subscriptions.update(subscriptionId: self.subscriptionId, SquareContracts3.Webhooks.Subscriptions.Request.Update(subscription: subscription))
    }

    public func delete() async throws(Square.Failure) -> Square.DeleteWebhookSubscriptionResponse { try await self.contract.webhooks.subscriptions.delete(subscriptionId: self.subscriptionId) }

    public func signatureKey(idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.UpdateWebhookSubscriptionSignatureKeyResponse {
        try await self.contract.webhooks.subscriptions.signatureKey(subscriptionId: self.subscriptionId, SquareContracts3.Webhooks.Subscriptions.Request.SignatureKey(idempotencyKey: idempotencyKey))
    }

    public func test(eventType: String? = nil) async throws(Square.Failure) -> Square.TestWebhookSubscriptionResponse {
        try await self.contract.webhooks.subscriptions.test(subscriptionId: self.subscriptionId, SquareContracts3.Webhooks.Subscriptions.Request.Test(eventType: eventType))
    }
}
