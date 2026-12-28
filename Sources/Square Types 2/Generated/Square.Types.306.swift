public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifierLocationOverrides: Hashable, Sendable, JSON.Coded {
        public var locationId: String?
        public var priceMoney: Square.Money?
        public var soldOut: Bool?

        public init(locationId: String? = nil, priceMoney: Square.Money? = nil, soldOut: Bool? = nil) {
            self.locationId = locationId
            self.priceMoney = priceMoney
            self.soldOut = soldOut
        }
    }
}
