import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Webhooks {
    public struct EventTypes: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Webhooks {
    public var eventTypes: Square.Path.Webhooks.EventTypes { .init(contract: contract) }
}

extension Square.Path.Webhooks.EventTypes {
    public func list(apiVersion: String? = nil) async throws(Square.Failure) -> Square.ListWebhookEventTypesResponse {
        try await self.contract.webhooks.eventTypes.list(SquareContracts3.Webhooks.EventTypes.Request.ListQuery(apiVersion: apiVersion))
    }
}
