public import Square_Types

extension Square.Path.Subscription {
    public struct Actions: Sendable {
        package let contract: SquareContracts.API
        package let subscriptionId: String
    }
}

extension Square.Path.Subscription {
    public var actions: Square.Path.Subscription.Actions { .init(contract: contract, subscriptionId: subscriptionId) }
}
