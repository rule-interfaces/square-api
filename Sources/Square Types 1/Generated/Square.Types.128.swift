public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftCardActivityImport: Hashable, Sendable, JSON.Coded {
        public var amountMoney: Square.Money

        public init(amountMoney: Square.Money) {
            self.amountMoney = amountMoney
        }
    }
}
