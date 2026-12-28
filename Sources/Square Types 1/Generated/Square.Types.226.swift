public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalRecipient: Hashable, Sendable, JSON.Coded {
        public var locationId: String
        public var amountMoney: Square.Money
        public var description: String?
        public var receivableId: String?

        public init(locationId: String, amountMoney: Square.Money, description: String? = nil, receivableId: String? = nil) {
            self.locationId = locationId
            self.amountMoney = amountMoney
            self.description = description
            self.receivableId = receivableId
        }
    }
}
