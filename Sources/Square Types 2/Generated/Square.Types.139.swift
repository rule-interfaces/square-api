public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPaymentLinksResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var paymentLinks: [Square.PaymentLink]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, paymentLinks: [Square.PaymentLink]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.paymentLinks = paymentLinks
            self.cursor = cursor
        }
    }
}
