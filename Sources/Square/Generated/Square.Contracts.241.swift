public import Coder
public import IETF_RFC_3339
public import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path {
    public struct Subscription: Sendable {
        package let contract: SquareContracts.API
        package let subscriptionId: String
    }
}

extension Square.Path {
    public func subscription(_ subscriptionId: String) -> Square.Path.Subscription { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Square.Path.Subscription {
    public func get(include: String? = nil) async throws(Square.Failure) -> Square.RetrieveSubscriptionResponse {
        try await self.contract.subscriptions.get(subscriptionId: self.subscriptionId, SquareContracts3.Subscriptions.Request.GetQuery(include: include))
    }

    public func update(subscription: Square.Subscription? = nil) async throws(Square.Failure) -> Square.UpdateSubscriptionResponse {
        try await self.contract.subscriptions.update(subscriptionId: self.subscriptionId, SquareContracts3.Subscriptions.Request.Update(subscription: subscription))
    }

    public func billingAnchor(
        monthlyBillingAnchorDate: Int64? = nil,
        effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Square.Failure) -> Square.ChangeBillingAnchorDateResponse {
        try await self.contract.subscriptions.billingAnchor(
            subscriptionId: self.subscriptionId,
            SquareContracts3.Subscriptions.Request.BillingAnchor(monthlyBillingAnchorDate: monthlyBillingAnchorDate, effectiveDate: effectiveDate)
        )
    }

    public func cancel() async throws(Square.Failure) -> Square.CancelSubscriptionResponse { try await self.contract.subscriptions.cancel(subscriptionId: self.subscriptionId) }

    public func pause(
        pauseEffectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        pauseCycleDuration: Int64? = nil,
        resumeEffectiveDate: String? = nil,
        resumeChangeTiming: SquareContracts3.Subscriptions.Request.Pause.ResumeChangeTiming? = nil,
        pauseReason: String? = nil
    ) async throws(Square.Failure) -> Square.PauseSubscriptionResponse {
        try await self.contract.subscriptions.pause(
            subscriptionId: self.subscriptionId,
            SquareContracts3.Subscriptions.Request.Pause(
                pauseEffectiveDate: pauseEffectiveDate,
                pauseCycleDuration: pauseCycleDuration,
                resumeEffectiveDate: resumeEffectiveDate,
                resumeChangeTiming: resumeChangeTiming,
                pauseReason: pauseReason
            )
        )
    }

    public func resume(
        resumeEffectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        resumeChangeTiming: SquareContracts3.Subscriptions.Request.Resume.ResumeChangeTiming? = nil
    ) async throws(Square.Failure) -> Square.ResumeSubscriptionResponse {
        try await self.contract.subscriptions.resume(
            subscriptionId: self.subscriptionId,
            SquareContracts3.Subscriptions.Request.Resume(resumeEffectiveDate: resumeEffectiveDate, resumeChangeTiming: resumeChangeTiming)
        )
    }

    public func swapPlan(newPlanVariationId: String? = nil, phases: [Square.PhaseInput]? = nil) async throws(Square.Failure) -> Square.SwapPlanResponse {
        try await self.contract.subscriptions.swapPlan(subscriptionId: self.subscriptionId, SquareContracts3.Subscriptions.Request.SwapPlan(newPlanVariationId: newPlanVariationId, phases: phases))
    }
}
