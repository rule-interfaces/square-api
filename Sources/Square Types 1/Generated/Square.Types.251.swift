public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardSurchargeDetails: Hashable, Sendable, JSON.Coded {
        public var cardSurchargeMoney: Square.Money?

        public init(cardSurchargeMoney: Square.Money? = nil) {
            self.cardSurchargeMoney = cardSurchargeMoney
        }
    }
}
