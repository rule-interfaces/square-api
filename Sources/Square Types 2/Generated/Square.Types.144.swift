public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrievePaymentLinkResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var paymentLink: Square.PaymentLink?

        @inline(never)
        public init(errors: [Square.Error]? = nil, paymentLink: Square.PaymentLink? = nil) {
            self.errors = errors
            self.paymentLink = paymentLink
        }
    }
}
