public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuickPay: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var priceMoney: Square.Money
        public var locationId: String

        public init(name: String, priceMoney: Square.Money, locationId: String) {
            self.name = name
            self.priceMoney = priceMoney
            self.locationId = locationId
        }
    }
}
