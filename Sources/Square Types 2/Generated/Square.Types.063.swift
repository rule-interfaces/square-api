public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveGiftCardFromNonceResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var giftCard: Square.GiftCard?

        public init(errors: [Square.Error]? = nil, giftCard: Square.GiftCard? = nil) {
            self.errors = errors
            self.giftCard = giftCard
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListGiftCardsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var giftCards: [Square.GiftCard]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, giftCards: [Square.GiftCard]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.giftCards = giftCards
            self.cursor = cursor
        }
    }
}
