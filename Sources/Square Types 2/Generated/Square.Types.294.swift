public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionEvent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var subscriptionEventType: Square.SubscriptionEvent.SubscriptionEventType
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var planVariationId: String
        public var monthlyBillingAnchorDate: Int64?
        public var info: Square.SubscriptionEventInfo?
        public var phases: [Square.Phase]?

        public init(
            id: String,
            subscriptionEventType: Square.SubscriptionEvent.SubscriptionEventType,
            effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            planVariationId: String,
            monthlyBillingAnchorDate: Int64? = nil,
            info: Square.SubscriptionEventInfo? = nil,
            phases: [Square.Phase]? = nil
        ) {
            self.id = id
            self.subscriptionEventType = subscriptionEventType
            self.effectiveDate = effectiveDate
            self.planVariationId = planVariationId
            self.monthlyBillingAnchorDate = monthlyBillingAnchorDate
            self.info = info
            self.phases = phases
        }
    }
}

extension Square.SubscriptionEvent.SubscriptionEventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "START_SUBSCRIPTION": .startSubscription
            case "PLAN_CHANGE": .planChange
            case "STOP_SUBSCRIPTION": .stopSubscription
            case "DEACTIVATE_SUBSCRIPTION": .deactivateSubscription
            case "RESUME_SUBSCRIPTION": .resumeSubscription
            case "PAUSE_SUBSCRIPTION": .pauseSubscription
            case "BILLING_ANCHOR_DATE_CHANGED": .billingAnchorDateChanged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .startSubscription: "START_SUBSCRIPTION"
        case .planChange: "PLAN_CHANGE"
        case .stopSubscription: "STOP_SUBSCRIPTION"
        case .deactivateSubscription: "DEACTIVATE_SUBSCRIPTION"
        case .resumeSubscription: "RESUME_SUBSCRIPTION"
        case .pauseSubscription: "PAUSE_SUBSCRIPTION"
        case .billingAnchorDateChanged: "BILLING_ANCHOR_DATE_CHANGED"
        case .other(let value): value
        }
    }
}

extension Square.SubscriptionEvent {
    public enum SubscriptionEventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case startSubscription
        case planChange
        case stopSubscription
        case deactivateSubscription
        case resumeSubscription
        case pauseSubscription
        case billingAnchorDateChanged
        case other(String)
    }
}
