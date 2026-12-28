public import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Webhooks {
    public struct Subscriptions: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Webhooks {
    public var subscriptions: Square.Path.Webhooks.Subscriptions { .init(contract: contract) }
}

extension Square.Path.Webhooks.Subscriptions {
    public func list(
        cursor: String? = nil,
        includeDisabled: Bool? = nil,
        sortOrder: SquareContracts3.Webhooks.Subscriptions.Request.ListQuery.SortOrder? = nil,
        limit: Int64? = nil
    ) async throws(Square.Failure) -> Square.ListWebhookSubscriptionsResponse {
        try await self.contract.webhooks.subscriptions.list(
            SquareContracts3.Webhooks.Subscriptions.Request.ListQuery(cursor: cursor, includeDisabled: includeDisabled, sortOrder: sortOrder, limit: limit)
        )
    }

    public func create(subscription: Square.WebhookSubscription, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.CreateWebhookSubscriptionResponse {
        try await self.contract.webhooks.subscriptions.create(SquareContracts3.Webhooks.Subscriptions.Request.Create(subscription: subscription, idempotencyKey: idempotencyKey))
    }
}
