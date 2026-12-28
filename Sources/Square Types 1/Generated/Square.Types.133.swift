public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftCardActivityTransferBalanceFrom: Hashable, Sendable, JSON.Coded {
        public var transferToGiftCardId: String
        public var amountMoney: Square.Money

        public init(transferToGiftCardId: String, amountMoney: Square.Money) {
            self.transferToGiftCardId = transferToGiftCardId
            self.amountMoney = amountMoney
        }
    }
}
