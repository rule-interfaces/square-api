public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderRoundingAdjustment: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var name: String?
        public var amountMoney: Square.Money?

        public init(uid: String? = nil, name: String? = nil, amountMoney: Square.Money? = nil) {
            self.uid = uid
            self.name = name
            self.amountMoney = amountMoney
        }
    }
}
