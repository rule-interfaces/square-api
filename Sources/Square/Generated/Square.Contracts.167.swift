import Square_Contracts_3
public import Square_Types
public import Square_Types_1

extension Square.Path.Subscriptions {
    public struct BulkSwapPlan: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Subscriptions {
    public var bulkSwapPlan: Square.Path.Subscriptions.BulkSwapPlan { .init(contract: contract) }
}

extension Square.Path.Subscriptions.BulkSwapPlan {
    public func create(newPlanVariationId: String, oldPlanVariationId: String, locationId: String) async throws(Square.Failure) -> Square.BulkSwapPlanResponse {
        try await self.contract.subscriptions.bulkSwapPlan.create(
            SquareContracts3.Subscriptions.BulkSwapPlan.Request.Create(newPlanVariationId: newPlanVariationId, oldPlanVariationId: oldPlanVariationId, locationId: locationId)
        )
    }
}
