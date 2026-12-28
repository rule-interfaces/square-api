public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePaymentResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var payment: Square.Indirect<Square.Payment>?

        public init(errors: [Square.Error]? = nil, payment: Square.Indirect<Square.Payment>? = nil) {
            self.errors = errors
            self.payment = payment
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPaymentResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var payment: Square.Indirect<Square.Payment>?

        public init(errors: [Square.Error]? = nil, payment: Square.Indirect<Square.Payment>? = nil) {
            self.errors = errors
            self.payment = payment
        }
    }
}
