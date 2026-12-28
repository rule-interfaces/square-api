public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionAction: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: Square.SubscriptionAction.TypeValue?
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var monthlyBillingAnchorDate: Int64?
        public var phases: [Square.Phase]?
        public var newPlanVariationId: String?

        public init(
            id: String? = nil,
            type: Square.SubscriptionAction.TypeValue? = nil,
            effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            monthlyBillingAnchorDate: Int64? = nil,
            phases: [Square.Phase]? = nil,
            newPlanVariationId: String? = nil
        ) {
            self.id = id
            self.type = type
            self.effectiveDate = effectiveDate
            self.monthlyBillingAnchorDate = monthlyBillingAnchorDate
            self.phases = phases
            self.newPlanVariationId = newPlanVariationId
        }
    }
}

extension Square.SubscriptionAction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CANCEL": .cancel
            case "PAUSE": .pause
            case "RESUME": .resume
            case "SWAP_PLAN": .swapPlan
            case "CHANGE_BILLING_ANCHOR_DATE": .changeBillingAnchorDate
            case "COMPLETE": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancel: "CANCEL"
        case .pause: "PAUSE"
        case .resume: "RESUME"
        case .swapPlan: "SWAP_PLAN"
        case .changeBillingAnchorDate: "CHANGE_BILLING_ANCHOR_DATE"
        case .complete: "COMPLETE"
        case .other(let value): value
        }
    }
}

extension Square.SubscriptionAction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancel
        case pause
        case resume
        case swapPlan
        case changeBillingAnchorDate
        case complete
        case other(String)
    }
}
