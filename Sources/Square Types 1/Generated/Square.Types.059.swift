public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationDetailsCashRefundDetails: Hashable, Sendable, JSON.Coded {
        public var sellerSuppliedMoney: Square.Money
        public var changeBackMoney: Square.Money?

        public init(sellerSuppliedMoney: Square.Money, changeBackMoney: Square.Money? = nil) {
            self.sellerSuppliedMoney = sellerSuppliedMoney
            self.changeBackMoney = changeBackMoney
        }
    }
}
