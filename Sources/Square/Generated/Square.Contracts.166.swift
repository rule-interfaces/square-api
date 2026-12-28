public import Coder
public import IETF_RFC_3339
import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path {
    public struct Subscriptions: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var subscriptions: Square.Path.Subscriptions { .init(contract: contract) }
}

extension Square.Path.Subscriptions {
    public func create(
        locationId: String,
        customerId: String,
        idempotencyKey: String? = nil,
        planVariationId: String? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        canceledDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        taxPercentage: String? = nil,
        priceOverrideMoney: Square.Money? = nil,
        cardId: String? = nil,
        timezone: String? = nil,
        source: Square.SubscriptionSource? = nil,
        monthlyBillingAnchorDate: Int64? = nil,
        phases: [Square.Phase]? = nil
    ) async throws(Square.Failure) -> Square.CreateSubscriptionResponse {
        try await self.contract.subscriptions.create(
            SquareContracts3.Subscriptions.Request.Create(
                locationId: locationId,
                customerId: customerId,
                idempotencyKey: idempotencyKey,
                planVariationId: planVariationId,
                startDate: startDate,
                canceledDate: canceledDate,
                taxPercentage: taxPercentage,
                priceOverrideMoney: priceOverrideMoney,
                cardId: cardId,
                timezone: timezone,
                source: source,
                monthlyBillingAnchorDate: monthlyBillingAnchorDate,
                phases: phases
            )
        )
    }
}
