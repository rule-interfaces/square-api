public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCardsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var cards: [Square.Card]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, cards: [Square.Card]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.cards = cards
            self.cursor = cursor
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCardResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var card: Square.Card?

        @inline(never)
        public init(errors: [Square.Error]? = nil, card: Square.Card? = nil) {
            self.errors = errors
            self.card = card
        }
    }
}
