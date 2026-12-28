public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItem: Hashable, Sendable, JSON.Coded {
        public var quantity: String
        public var uid: String?
        public var name: String?
        public var quantityUnit: Square.OrderQuantityUnit?
        public var note: String?
        public var catalogObjectId: String?
        public var catalogVersion: Int64?
        public var variationName: String?
        public var itemType: Square.OrderLineItem.ItemType?
        public var metadata: [String: String]?
        public var modifiers: [Square.OrderLineItemModifier]?
        public var appliedTaxes: [Square.OrderLineItemAppliedTax]?
        public var appliedDiscounts: [Square.OrderLineItemAppliedDiscount]?
        public var appliedServiceCharges: [Square.OrderLineItemAppliedServiceCharge]?
        public var basePriceMoney: Square.Money?
        public var variationTotalPriceMoney: Square.Money?
        public var grossSalesMoney: Square.Money?
        public var totalTaxMoney: Square.Money?
        public var totalDiscountMoney: Square.Money?
        public var totalMoney: Square.Money?
        public var pricingBlocklists: Square.OrderLineItemPricingBlocklists?
        public var totalServiceChargeMoney: Square.Money?

        @inline(never)
        public init(
            quantity: String,
            uid: String? = nil,
            name: String? = nil,
            quantityUnit: Square.OrderQuantityUnit? = nil,
            note: String? = nil,
            catalogObjectId: String? = nil,
            catalogVersion: Int64? = nil,
            variationName: String? = nil,
            itemType: Square.OrderLineItem.ItemType? = nil,
            metadata: [String: String]? = nil,
            modifiers: [Square.OrderLineItemModifier]? = nil,
            appliedTaxes: [Square.OrderLineItemAppliedTax]? = nil,
            appliedDiscounts: [Square.OrderLineItemAppliedDiscount]? = nil,
            appliedServiceCharges: [Square.OrderLineItemAppliedServiceCharge]? = nil,
            basePriceMoney: Square.Money? = nil,
            variationTotalPriceMoney: Square.Money? = nil,
            grossSalesMoney: Square.Money? = nil,
            totalTaxMoney: Square.Money? = nil,
            totalDiscountMoney: Square.Money? = nil,
            totalMoney: Square.Money? = nil,
            pricingBlocklists: Square.OrderLineItemPricingBlocklists? = nil,
            totalServiceChargeMoney: Square.Money? = nil
        ) {
            self.quantity = quantity
            self.uid = uid
            self.name = name
            self.quantityUnit = quantityUnit
            self.note = note
            self.catalogObjectId = catalogObjectId
            self.catalogVersion = catalogVersion
            self.variationName = variationName
            self.itemType = itemType
            self.metadata = metadata
            self.modifiers = modifiers
            self.appliedTaxes = appliedTaxes
            self.appliedDiscounts = appliedDiscounts
            self.appliedServiceCharges = appliedServiceCharges
            self.basePriceMoney = basePriceMoney
            self.variationTotalPriceMoney = variationTotalPriceMoney
            self.grossSalesMoney = grossSalesMoney
            self.totalTaxMoney = totalTaxMoney
            self.totalDiscountMoney = totalDiscountMoney
            self.totalMoney = totalMoney
            self.pricingBlocklists = pricingBlocklists
            self.totalServiceChargeMoney = totalServiceChargeMoney
        }
    }
}

extension Square.OrderLineItem.ItemType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ITEM": .item
            case "CUSTOM_AMOUNT": .customAmount
            case "GIFT_CARD": .giftCard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .item: "ITEM"
        case .customAmount: "CUSTOM_AMOUNT"
        case .giftCard: "GIFT_CARD"
        case .other(let value): value
        }
    }
}

extension Square.OrderLineItem {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case item
        case customAmount
        case giftCard
        case other(String)
    }
}
