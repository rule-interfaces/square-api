public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenderCashDetails: Hashable, Sendable, JSON.Coded {
        public var buyerTenderedMoney: Square.Money?
        public var changeBackMoney: Square.Money?

        public init(buyerTenderedMoney: Square.Money? = nil, changeBackMoney: Square.Money? = nil) {
            self.buyerTenderedMoney = buyerTenderedMoney
            self.changeBackMoney = changeBackMoney
        }
    }
}
