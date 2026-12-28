public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderMoneyAmounts: Hashable, Sendable, JSON.Coded {
        public var totalMoney: Square.Money?
        public var taxMoney: Square.Money?
        public var discountMoney: Square.Money?
        public var tipMoney: Square.Money?
        public var serviceChargeMoney: Square.Money?

        public init(totalMoney: Square.Money? = nil, taxMoney: Square.Money? = nil, discountMoney: Square.Money? = nil, tipMoney: Square.Money? = nil, serviceChargeMoney: Square.Money? = nil) {
            self.totalMoney = totalMoney
            self.taxMoney = taxMoney
            self.discountMoney = discountMoney
            self.tipMoney = tipMoney
            self.serviceChargeMoney = serviceChargeMoney
        }
    }
}
