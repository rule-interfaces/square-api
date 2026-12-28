public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemModifier: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var catalogObjectId: String?
        public var catalogVersion: Int64?
        public var name: String?
        public var quantity: String?
        public var basePriceMoney: Square.Money?
        public var totalPriceMoney: Square.Money?
        public var metadata: [String: String]?
        public var parentModifierUid: String?

        public init(
            uid: String? = nil,
            catalogObjectId: String? = nil,
            catalogVersion: Int64? = nil,
            name: String? = nil,
            quantity: String? = nil,
            basePriceMoney: Square.Money? = nil,
            totalPriceMoney: Square.Money? = nil,
            metadata: [String: String]? = nil,
            parentModifierUid: String? = nil
        ) {
            self.uid = uid
            self.catalogObjectId = catalogObjectId
            self.catalogVersion = catalogVersion
            self.name = name
            self.quantity = quantity
            self.basePriceMoney = basePriceMoney
            self.totalPriceMoney = totalPriceMoney
            self.metadata = metadata
            self.parentModifierUid = parentModifierUid
        }
    }
}
