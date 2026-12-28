public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveCardResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var card: Square.Card?

        @inline(never)
        public init(errors: [Square.Error]? = nil, card: Square.Card? = nil) {
            self.errors = errors
            self.card = card
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisableCardResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var card: Square.Card?

        @inline(never)
        public init(errors: [Square.Error]? = nil, card: Square.Card? = nil) {
            self.errors = errors
            self.card = card
        }
    }
}
