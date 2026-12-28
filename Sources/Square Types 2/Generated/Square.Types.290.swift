public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SquareAccountDetails: Hashable, Sendable, JSON.Coded {
        public var paymentSourceToken: String?
        public var errors: [Square.Error]?

        public init(paymentSourceToken: String? = nil, errors: [Square.Error]? = nil) {
            self.paymentSourceToken = paymentSourceToken
            self.errors = errors
        }
    }
}
