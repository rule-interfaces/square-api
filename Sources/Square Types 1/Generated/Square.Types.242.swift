public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentFulfillmentEntry: Hashable, Sendable, JSON.Coded {
        public var lineItemUid: String
        public var quantity: String
        public var uid: String?
        public var metadata: [String: String]?

        public init(lineItemUid: String, quantity: String, uid: String? = nil, metadata: [String: String]? = nil) {
            self.lineItemUid = lineItemUid
            self.quantity = quantity
            self.uid = uid
            self.metadata = metadata
        }
    }
}
