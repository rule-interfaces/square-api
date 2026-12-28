public import JSON
public import JSON_Macros
public import Square_Types_1
public import Square_Types_2

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePaymentLinkResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var paymentLink: Square.PaymentLink?
        public var relatedResources: Square.PaymentLinkRelatedResources?

        @inline(never)
        public init(errors: [Square.Error]? = nil, paymentLink: Square.PaymentLink? = nil, relatedResources: Square.PaymentLinkRelatedResources? = nil) {
            self.errors = errors
            self.paymentLink = paymentLink
            self.relatedResources = relatedResources
        }
    }
}
