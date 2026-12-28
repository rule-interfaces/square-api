public import JSON
public import JSON_Macros
public import Square_Types_1
public import Square_Types_2

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCheckoutResponse: Hashable, Sendable, JSON.Coded {
        public var checkout: Square.Checkout?
        public var errors: [Square.Error]?

        @inline(never)
        public init(checkout: Square.Checkout? = nil, errors: [Square.Error]? = nil) {
            self.checkout = checkout
            self.errors = errors
        }
    }
}
