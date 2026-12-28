public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderReturn: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var sourceOrderId: String?
        public var returnLineItems: [Square.OrderReturnLineItem]?
        public var returnServiceCharges: [Square.OrderReturnServiceCharge]?
        public var returnTaxes: [Square.OrderReturnTax]?
        public var returnDiscounts: [Square.OrderReturnDiscount]?
        public var returnTips: [Square.OrderReturnTip]?
        public var roundingAdjustment: Square.OrderRoundingAdjustment?
        public var returnAmounts: Square.OrderMoneyAmounts?

        public init(
            uid: String? = nil,
            sourceOrderId: String? = nil,
            returnLineItems: [Square.OrderReturnLineItem]? = nil,
            returnServiceCharges: [Square.OrderReturnServiceCharge]? = nil,
            returnTaxes: [Square.OrderReturnTax]? = nil,
            returnDiscounts: [Square.OrderReturnDiscount]? = nil,
            returnTips: [Square.OrderReturnTip]? = nil,
            roundingAdjustment: Square.OrderRoundingAdjustment? = nil,
            returnAmounts: Square.OrderMoneyAmounts? = nil
        ) {
            self.uid = uid
            self.sourceOrderId = sourceOrderId
            self.returnLineItems = returnLineItems
            self.returnServiceCharges = returnServiceCharges
            self.returnTaxes = returnTaxes
            self.returnDiscounts = returnDiscounts
            self.returnTips = returnTips
            self.roundingAdjustment = roundingAdjustment
            self.returnAmounts = returnAmounts
        }
    }
}
