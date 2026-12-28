public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SaveCardOptions: Hashable, Sendable, JSON.Coded {
        public var customerId: String
        public var cardId: String?
        public var referenceId: String?

        public init(customerId: String, cardId: String? = nil, referenceId: String? = nil) {
            self.customerId = customerId
            self.cardId = cardId
            self.referenceId = referenceId
        }
    }
}
