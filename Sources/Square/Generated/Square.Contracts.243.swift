import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Subscription {
    public struct Events: Sendable {
        package let contract: SquareContracts.API
        package let subscriptionId: String
    }
}

extension Square.Path.Subscription {
    public var events: Square.Path.Subscription.Events { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Square.Path.Subscription.Events {
    public func list(cursor: String? = nil, limit: Int64? = nil) async throws(Square.Failure) -> Square.ListSubscriptionEventsResponse {
        try await self.contract.subscriptions.events.list(subscriptionId: self.subscriptionId, SquareContracts3.Subscriptions.Events.Request.ListQuery(cursor: cursor, limit: limit))
    }
}
