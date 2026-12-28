public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePaymentResponse: Hashable, Sendable, JSON.Coded {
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
    public struct CancelPaymentResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var payment: Square.Indirect<Square.Payment>?

        public init(errors: [Square.Error]? = nil, payment: Square.Indirect<Square.Payment>? = nil) {
            self.errors = errors
            self.payment = payment
        }
    }
}
