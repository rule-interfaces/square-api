public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelPaymentByIdempotencyKeyResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?

        public init(errors: [Square.Error]? = nil) {
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashPaymentDetails: Hashable, Sendable, JSON.Coded {
        public var buyerSuppliedMoney: Square.Money
        public var changeBackMoney: Square.Money?

        public init(buyerSuppliedMoney: Square.Money, changeBackMoney: Square.Money? = nil) {
            self.buyerSuppliedMoney = buyerSuppliedMoney
            self.changeBackMoney = changeBackMoney
        }
    }
}
