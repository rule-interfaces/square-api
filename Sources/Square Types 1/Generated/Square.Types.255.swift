public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LightningDetails: Hashable, Sendable, JSON.Coded {
        public var paymentUrl: String?

        public init(paymentUrl: String? = nil) {
            self.paymentUrl = paymentUrl
        }
    }
}
