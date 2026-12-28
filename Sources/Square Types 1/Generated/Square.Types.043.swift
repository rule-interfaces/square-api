public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChargeRequestAdditionalRecipient: Hashable, Sendable, JSON.Coded {
        public var locationId: String
        public var description: String
        public var amountMoney: Square.Money

        public init(locationId: String, description: String, amountMoney: Square.Money) {
            self.locationId = locationId
            self.description = description
            self.amountMoney = amountMoney
        }
    }
}
