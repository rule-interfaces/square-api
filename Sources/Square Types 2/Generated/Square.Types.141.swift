public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        public var locationId: String
        public var id: String?
        public var referenceId: String?
        public var source: Square.OrderSource?
        public var customerId: String?
        public var lineItems: [Square.OrderLineItem]?
        public var taxes: [Square.OrderLineItemTax]?
        public var discounts: [Square.OrderLineItemDiscount]?
        public var serviceCharges: [Square.OrderServiceCharge]?
        public var fulfillments: [Square.Fulfillment]?
        public var returns: [Square.OrderReturn]?
        public var returnAmounts: Square.OrderMoneyAmounts?
        public var netAmounts: Square.OrderMoneyAmounts?
        public var roundingAdjustment: Square.OrderRoundingAdjustment?
        public var tenders: [Square.Tender]?
        public var refunds: [Square.Refund]?
        public var metadata: [String: String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Square.Order.State?
        public var version: Int64?
        public var totalMoney: Square.Money?
        public var totalTaxMoney: Square.Money?
        public var totalDiscountMoney: Square.Money?
        public var totalTipMoney: Square.Money?
        public var totalServiceChargeMoney: Square.Money?
        public var ticketName: String?
        public var pricingOptions: Square.OrderPricingOptions?
        public var rewards: [Square.OrderReward]?
        public var netAmountDueMoney: Square.Money?

        @inline(never)
        public init(
            locationId: String,
            id: String? = nil,
            referenceId: String? = nil,
            source: Square.OrderSource? = nil,
            customerId: String? = nil,
            lineItems: [Square.OrderLineItem]? = nil,
            taxes: [Square.OrderLineItemTax]? = nil,
            discounts: [Square.OrderLineItemDiscount]? = nil,
            serviceCharges: [Square.OrderServiceCharge]? = nil,
            fulfillments: [Square.Fulfillment]? = nil,
            returns: [Square.OrderReturn]? = nil,
            returnAmounts: Square.OrderMoneyAmounts? = nil,
            netAmounts: Square.OrderMoneyAmounts? = nil,
            roundingAdjustment: Square.OrderRoundingAdjustment? = nil,
            tenders: [Square.Tender]? = nil,
            refunds: [Square.Refund]? = nil,
            metadata: [String: String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Square.Order.State? = nil,
            version: Int64? = nil,
            totalMoney: Square.Money? = nil,
            totalTaxMoney: Square.Money? = nil,
            totalDiscountMoney: Square.Money? = nil,
            totalTipMoney: Square.Money? = nil,
            totalServiceChargeMoney: Square.Money? = nil,
            ticketName: String? = nil,
            pricingOptions: Square.OrderPricingOptions? = nil,
            rewards: [Square.OrderReward]? = nil,
            netAmountDueMoney: Square.Money? = nil
        ) {
            self.locationId = locationId
            self.id = id
            self.referenceId = referenceId
            self.source = source
            self.customerId = customerId
            self.lineItems = lineItems
            self.taxes = taxes
            self.discounts = discounts
            self.serviceCharges = serviceCharges
            self.fulfillments = fulfillments
            self.returns = returns
            self.returnAmounts = returnAmounts
            self.netAmounts = netAmounts
            self.roundingAdjustment = roundingAdjustment
            self.tenders = tenders
            self.refunds = refunds
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.closedAt = closedAt
            self.state = state
            self.version = version
            self.totalMoney = totalMoney
            self.totalTaxMoney = totalTaxMoney
            self.totalDiscountMoney = totalDiscountMoney
            self.totalTipMoney = totalTipMoney
            self.totalServiceChargeMoney = totalServiceChargeMoney
            self.ticketName = ticketName
            self.pricingOptions = pricingOptions
            self.rewards = rewards
            self.netAmountDueMoney = netAmountDueMoney
        }
    }
}

extension Square.Order.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "COMPLETED": .completed
            case "CANCELED": .canceled
            case "DRAFT": .draft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .completed: "COMPLETED"
        case .canceled: "CANCELED"
        case .draft: "DRAFT"
        case .other(let value): value
        }
    }
}

extension Square.Order {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case completed
        case canceled
        case draft
        case other(String)
    }
}
