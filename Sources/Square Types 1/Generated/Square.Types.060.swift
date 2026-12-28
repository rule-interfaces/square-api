public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationDetailsExternalRefundDetails: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var source: String
        public var sourceId: String?

        public init(type: String, source: String, sourceId: String? = nil) {
            self.type = type
            self.source = source
            self.sourceId = sourceId
        }
    }
}
