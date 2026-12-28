public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemAppliedDiscount: Hashable, Sendable, JSON.Coded {
        public var discountUid: String
        public var uid: String?
        public var appliedMoney: Square.Money?

        public init(discountUid: String, uid: String? = nil, appliedMoney: Square.Money? = nil) {
            self.discountUid = discountUid
            self.uid = uid
            self.appliedMoney = appliedMoney
        }
    }
}
