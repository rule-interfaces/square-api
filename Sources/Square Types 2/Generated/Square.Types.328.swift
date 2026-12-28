public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderReturnLineItem: Hashable, Sendable, JSON.Coded {
        public var quantity: String
        public var uid: String?
        public var sourceLineItemUid: String?
        public var name: String?
        public var quantityUnit: Square.OrderQuantityUnit?
        public var note: String?
        public var catalogObjectId: String?
        public var catalogVersion: Int64?
        public var variationName: String?
        public var itemType: Square.OrderReturnLineItem.ItemType?
        public var returnModifiers: [Square.OrderReturnLineItemModifier]?
        public var appliedTaxes: [Square.OrderLineItemAppliedTax]?
        public var appliedDiscounts: [Square.OrderLineItemAppliedDiscount]?
        public var basePriceMoney: Square.Money?
        public var variationTotalPriceMoney: Square.Money?
        public var grossReturnMoney: Square.Money?
        public var totalTaxMoney: Square.Money?
        public var totalDiscountMoney: Square.Money?
        public var totalMoney: Square.Money?
        public var appliedServiceCharges: [Square.OrderLineItemAppliedServiceCharge]?
        public var totalServiceChargeMoney: Square.Money?

        public init(
            quantity: String,
            uid: String? = nil,
            sourceLineItemUid: String? = nil,
            name: String? = nil,
            quantityUnit: Square.OrderQuantityUnit? = nil,
            note: String? = nil,
            catalogObjectId: String? = nil,
            catalogVersion: Int64? = nil,
            variationName: String? = nil,
            itemType: Square.OrderReturnLineItem.ItemType? = nil,
            returnModifiers: [Square.OrderReturnLineItemModifier]? = nil,
            appliedTaxes: [Square.OrderLineItemAppliedTax]? = nil,
            appliedDiscounts: [Square.OrderLineItemAppliedDiscount]? = nil,
            basePriceMoney: Square.Money? = nil,
            variationTotalPriceMoney: Square.Money? = nil,
            grossReturnMoney: Square.Money? = nil,
            totalTaxMoney: Square.Money? = nil,
            totalDiscountMoney: Square.Money? = nil,
            totalMoney: Square.Money? = nil,
            appliedServiceCharges: [Square.OrderLineItemAppliedServiceCharge]? = nil,
            totalServiceChargeMoney: Square.Money? = nil
        ) {
            self.quantity = quantity
            self.uid = uid
            self.sourceLineItemUid = sourceLineItemUid
            self.name = name
            self.quantityUnit = quantityUnit
            self.note = note
            self.catalogObjectId = catalogObjectId
            self.catalogVersion = catalogVersion
            self.variationName = variationName
            self.itemType = itemType
            self.returnModifiers = returnModifiers
            self.appliedTaxes = appliedTaxes
            self.appliedDiscounts = appliedDiscounts
            self.basePriceMoney = basePriceMoney
            self.variationTotalPriceMoney = variationTotalPriceMoney
            self.grossReturnMoney = grossReturnMoney
            self.totalTaxMoney = totalTaxMoney
            self.totalDiscountMoney = totalDiscountMoney
            self.totalMoney = totalMoney
            self.appliedServiceCharges = appliedServiceCharges
            self.totalServiceChargeMoney = totalServiceChargeMoney
        }
    }
}

extension Square.OrderReturnLineItem.ItemType {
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

extension Square.OrderReturnLineItem {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case item
        case customAmount
        case giftCard
        case other(String)
    }
}
