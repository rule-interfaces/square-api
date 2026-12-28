public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceiptOptions: Hashable, Sendable, JSON.Coded {
        public var paymentId: String
        public var printOnly: Bool?
        public var isDuplicate: Bool?

        public init(paymentId: String, printOnly: Bool? = nil, isDuplicate: Bool? = nil) {
            self.paymentId = paymentId
            self.printOnly = printOnly
            self.isDuplicate = isDuplicate
        }
    }
}
