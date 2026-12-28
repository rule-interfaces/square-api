public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnlinkCustomerFromGiftCardResponse: Hashable, Sendable, JSON.Coded {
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
    public struct RetrieveGiftCardResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var giftCard: Square.GiftCard?

        public init(errors: [Square.Error]? = nil, giftCard: Square.GiftCard? = nil) {
            self.errors = errors
            self.giftCard = giftCard
        }
    }
}
