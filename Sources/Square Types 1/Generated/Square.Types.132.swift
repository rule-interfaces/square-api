public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftCardActivityTransferBalanceTo: Hashable, Sendable, JSON.Coded {
        public var transferFromGiftCardId: String
        public var amountMoney: Square.Money

        public init(transferFromGiftCardId: String, amountMoney: Square.Money) {
            self.transferFromGiftCardId = transferFromGiftCardId
            self.amountMoney = amountMoney
        }
    }
}
