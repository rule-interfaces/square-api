public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var locationId: String?
        public var planVariationId: String?
        public var customerId: String?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var canceledDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var chargedThroughDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var status: Square.Subscription.Status?
        public var taxPercentage: String?
        public var invoiceIds: [String]?
        public var priceOverrideMoney: Square.Money?
        public var version: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var cardId: String?
        public var timezone: String?
        public var source: Square.SubscriptionSource?
        public var actions: [Square.SubscriptionAction]?
        public var monthlyBillingAnchorDate: Int64?
        public var phases: [Square.Phase]?
        public var completedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            id: String? = nil,
            locationId: String? = nil,
            planVariationId: String? = nil,
            customerId: String? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            canceledDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            chargedThroughDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            status: Square.Subscription.Status? = nil,
            taxPercentage: String? = nil,
            invoiceIds: [String]? = nil,
            priceOverrideMoney: Square.Money? = nil,
            version: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            cardId: String? = nil,
            timezone: String? = nil,
            source: Square.SubscriptionSource? = nil,
            actions: [Square.SubscriptionAction]? = nil,
            monthlyBillingAnchorDate: Int64? = nil,
            phases: [Square.Phase]? = nil,
            completedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.id = id
            self.locationId = locationId
            self.planVariationId = planVariationId
            self.customerId = customerId
            self.startDate = startDate
            self.canceledDate = canceledDate
            self.chargedThroughDate = chargedThroughDate
            self.status = status
            self.taxPercentage = taxPercentage
            self.invoiceIds = invoiceIds
            self.priceOverrideMoney = priceOverrideMoney
            self.version = version
            self.createdAt = createdAt
            self.cardId = cardId
            self.timezone = timezone
            self.source = source
            self.actions = actions
            self.monthlyBillingAnchorDate = monthlyBillingAnchorDate
            self.phases = phases
            self.completedDate = completedDate
        }
    }
}

extension Square.Subscription.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "ACTIVE": .active
            case "CANCELED": .canceled
            case "DEACTIVATED": .deactivated
            case "PAUSED": .paused
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .active: "ACTIVE"
        case .canceled: "CANCELED"
        case .deactivated: "DEACTIVATED"
        case .paused: "PAUSED"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension Square.Subscription {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case canceled
        case deactivated
        case paused
        case completed
        case other(String)
    }
}
