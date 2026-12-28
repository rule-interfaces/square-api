public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            var bulkSwapPlan: SquareContracts3.Subscriptions.BulkSwapPlan { get }
            var search: SquareContracts3.Subscriptions.Search { get }
            var actions: SquareContracts3.Subscriptions.Actions { get }
            var events: SquareContracts3.Subscriptions.Events { get }
            func create(_ request: SquareContracts3.Subscriptions.Request.Create) async throws(Square.Failure) -> Square.CreateSubscriptionResponse
            func get(subscriptionId: String, _ query: SquareContracts3.Subscriptions.Request.GetQuery) async throws(Square.Failure) -> Square.RetrieveSubscriptionResponse
            func update(subscriptionId: String, _ request: SquareContracts3.Subscriptions.Request.Update) async throws(Square.Failure) -> Square.UpdateSubscriptionResponse
            func billingAnchor(subscriptionId: String, _ request: SquareContracts3.Subscriptions.Request.BillingAnchor) async throws(Square.Failure) -> Square.ChangeBillingAnchorDateResponse
            func cancel(subscriptionId: String) async throws(Square.Failure) -> Square.CancelSubscriptionResponse
            func pause(subscriptionId: String, _ request: SquareContracts3.Subscriptions.Request.Pause) async throws(Square.Failure) -> Square.PauseSubscriptionResponse
            func resume(subscriptionId: String, _ request: SquareContracts3.Subscriptions.Request.Resume) async throws(Square.Failure) -> Square.ResumeSubscriptionResponse
            func swapPlan(subscriptionId: String, _ request: SquareContracts3.Subscriptions.Request.SwapPlan) async throws(Square.Failure) -> Square.SwapPlanResponse
        }
    }
}

extension SquareContracts3.Subscriptions: HTTP.Interface {}

extension SquareContracts3.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/subscriptions"
        HTTP.Body.json(SquareContracts3.Subscriptions.Request.Create.self)
    }
}

extension SquareContracts3.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/subscriptions"
        \.subscriptionId
        HTTP.Query.form(SquareContracts3.Subscriptions.Request.GetQuery.self)
    }
}

extension SquareContracts3.Subscriptions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/subscriptions"
        \.subscriptionId
        HTTP.Body.json(SquareContracts3.Subscriptions.Request.Update.self)
    }
}

extension SquareContracts3.Subscriptions.BillingAnchor: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/subscriptions"
        \.subscriptionId
        "billing-anchor"
        HTTP.Body.json(SquareContracts3.Subscriptions.Request.BillingAnchor.self)
    }
}

extension SquareContracts3.Subscriptions.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/subscriptions"
        \.subscriptionId
        "cancel"
    }
}

extension SquareContracts3.Subscriptions.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/subscriptions"
        \.subscriptionId
        "pause"
        HTTP.Body.json(SquareContracts3.Subscriptions.Request.Pause.self)
    }
}

extension SquareContracts3.Subscriptions.Resume: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/subscriptions"
        \.subscriptionId
        "resume"
        HTTP.Body.json(SquareContracts3.Subscriptions.Request.Resume.self)
    }
}

extension SquareContracts3.Subscriptions.SwapPlan: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/subscriptions"
        \.subscriptionId
        "swap-plan"
        HTTP.Body.json(SquareContracts3.Subscriptions.Request.SwapPlan.self)
    }
}

extension SquareContracts3.Subscriptions {
    public enum Request {}
}

extension SquareContracts3.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var locationId: String
        public var customerId: String
        public var idempotencyKey: String?
        public var planVariationId: String?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var canceledDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var taxPercentage: String?
        public var priceOverrideMoney: Square.Money?
        public var cardId: String?
        public var timezone: String?
        public var source: Square.SubscriptionSource?
        public var monthlyBillingAnchorDate: Int64?
        public var phases: [Square.Phase]?

        public init(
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
        ) {
            self.locationId = locationId
            self.customerId = customerId
            self.idempotencyKey = idempotencyKey
            self.planVariationId = planVariationId
            self.startDate = startDate
            self.canceledDate = canceledDate
            self.taxPercentage = taxPercentage
            self.priceOverrideMoney = priceOverrideMoney
            self.cardId = cardId
            self.timezone = timezone
            self.source = source
            self.monthlyBillingAnchorDate = monthlyBillingAnchorDate
            self.phases = phases
        }
    }
}

extension SquareContracts3.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension SquareContracts3.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var subscription: Square.Subscription?

        public init(subscription: Square.Subscription? = nil) {
            self.subscription = subscription
        }
    }
}

extension SquareContracts3.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingAnchor: Hashable, Sendable, JSON.Coded {
        public var monthlyBillingAnchorDate: Int64?
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(monthlyBillingAnchorDate: Int64? = nil, effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.monthlyBillingAnchorDate = monthlyBillingAnchorDate
            self.effectiveDate = effectiveDate
        }
    }
}

extension SquareContracts3.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pause: Hashable, Sendable, JSON.Coded {
        public var pauseEffectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var pauseCycleDuration: Int64?
        public var resumeEffectiveDate: String?
        public var resumeChangeTiming: SquareContracts3.Subscriptions.Request.Pause.ResumeChangeTiming?
        public var pauseReason: String?

        public init(
            pauseEffectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            pauseCycleDuration: Int64? = nil,
            resumeEffectiveDate: String? = nil,
            resumeChangeTiming: SquareContracts3.Subscriptions.Request.Pause.ResumeChangeTiming? = nil,
            pauseReason: String? = nil
        ) {
            self.pauseEffectiveDate = pauseEffectiveDate
            self.pauseCycleDuration = pauseCycleDuration
            self.resumeEffectiveDate = resumeEffectiveDate
            self.resumeChangeTiming = resumeChangeTiming
            self.pauseReason = pauseReason
        }
    }
}

extension SquareContracts3.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resume: Hashable, Sendable, JSON.Coded {
        public var resumeEffectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var resumeChangeTiming: SquareContracts3.Subscriptions.Request.Resume.ResumeChangeTiming?

        public init(resumeEffectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, resumeChangeTiming: SquareContracts3.Subscriptions.Request.Resume.ResumeChangeTiming? = nil) {
            self.resumeEffectiveDate = resumeEffectiveDate
            self.resumeChangeTiming = resumeChangeTiming
        }
    }
}

extension SquareContracts3.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwapPlan: Hashable, Sendable, JSON.Coded {
        public var newPlanVariationId: String?
        public var phases: [Square.PhaseInput]?

        public init(newPlanVariationId: String? = nil, phases: [Square.PhaseInput]? = nil) {
            self.newPlanVariationId = newPlanVariationId
            self.phases = phases
        }
    }
}

extension SquareContracts3.Subscriptions.Request.Pause.ResumeChangeTiming {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IMMEDIATE": .immediate
            case "END_OF_BILLING_CYCLE": .endOfBillingCycle
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .immediate: "IMMEDIATE"
        case .endOfBillingCycle: "END_OF_BILLING_CYCLE"
        case .other(let value): value
        }
    }
}

extension SquareContracts3.Subscriptions.Request.Pause {
    public enum ResumeChangeTiming: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case endOfBillingCycle
        case other(String)
    }
}

extension SquareContracts3.Subscriptions.Request.Resume.ResumeChangeTiming {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IMMEDIATE": .immediate
            case "END_OF_BILLING_CYCLE": .endOfBillingCycle
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .immediate: "IMMEDIATE"
        case .endOfBillingCycle: "END_OF_BILLING_CYCLE"
        case .other(let value): value
        }
    }
}

extension SquareContracts3.Subscriptions.Request.Resume {
    public enum ResumeChangeTiming: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case endOfBillingCycle
        case other(String)
    }
}
