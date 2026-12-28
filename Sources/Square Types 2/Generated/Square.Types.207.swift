public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DismissTerminalCheckoutResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var checkout: Square.TerminalCheckout?

        public init(errors: [Square.Error]? = nil, checkout: Square.TerminalCheckout? = nil) {
            self.errors = errors
            self.checkout = checkout
        }
    }
}
