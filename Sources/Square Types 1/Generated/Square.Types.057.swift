public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalPaymentDetails: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var source: String
        public var sourceId: String?
        public var sourceFeeMoney: Square.Money?

        public init(type: String, source: String, sourceId: String? = nil, sourceFeeMoney: Square.Money? = nil) {
            self.type = type
            self.source = source
            self.sourceId = sourceId
            self.sourceFeeMoney = sourceFeeMoney
        }
    }
}
