import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Subscription {
    public struct Action: Sendable {
        package let contract: SquareContracts.API
        package let subscriptionId: String
        package let actionId: String
    }
}

extension Square.Path.Subscription {
    public func action(_ actionId: String) -> Square.Path.Subscription.Action { .init(contract: contract, subscriptionId: subscriptionId, actionId: actionId) }
}

extension Square.Path.Subscription.Action {
    public func delete() async throws(Square.Failure) -> Square.DeleteSubscriptionActionResponse {
        try await self.contract.subscriptions.actions.delete(subscriptionId: self.subscriptionId, actionId: self.actionId)
    }
}
