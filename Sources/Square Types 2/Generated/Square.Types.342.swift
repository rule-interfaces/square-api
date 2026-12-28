public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderReturnLineItemModifier: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var sourceModifierUid: String?
        public var catalogObjectId: String?
        public var catalogVersion: Int64?
        public var name: String?
        public var basePriceMoney: Square.Money?
        public var totalPriceMoney: Square.Money?
        public var quantity: String?

        public init(
            uid: String? = nil,
            sourceModifierUid: String? = nil,
            catalogObjectId: String? = nil,
            catalogVersion: Int64? = nil,
            name: String? = nil,
            basePriceMoney: Square.Money? = nil,
            totalPriceMoney: Square.Money? = nil,
            quantity: String? = nil
        ) {
            self.uid = uid
            self.sourceModifierUid = sourceModifierUid
            self.catalogObjectId = catalogObjectId
            self.catalogVersion = catalogVersion
            self.name = name
            self.basePriceMoney = basePriceMoney
            self.totalPriceMoney = totalPriceMoney
            self.quantity = quantity
        }
    }
}
