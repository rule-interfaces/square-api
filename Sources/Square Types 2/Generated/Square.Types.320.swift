public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemAppliedTax: Hashable, Sendable, JSON.Coded {
        public var taxUid: String
        public var uid: String?
        public var appliedMoney: Square.Money?
        public var autoApplied: Bool?

        public init(taxUid: String, uid: String? = nil, appliedMoney: Square.Money? = nil, autoApplied: Bool? = nil) {
            self.taxUid = taxUid
            self.uid = uid
            self.appliedMoney = appliedMoney
            self.autoApplied = autoApplied
        }
    }
}
