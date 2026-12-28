public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingFee: Hashable, Sendable, JSON.Coded {
        public var charge: Square.Money
        public var name: String?

        public init(charge: Square.Money, name: String? = nil) {
            self.charge = charge
            self.name = name
        }
    }
}
