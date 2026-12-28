public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateGiftCardActivityResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var giftCardActivity: Square.GiftCardActivity?

        @inline(never)
        public init(errors: [Square.Error]? = nil, giftCardActivity: Square.GiftCardActivity? = nil) {
            self.errors = errors
            self.giftCardActivity = giftCardActivity
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveGiftCardFromGANResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var giftCard: Square.GiftCard?

        public init(errors: [Square.Error]? = nil, giftCard: Square.GiftCard? = nil) {
            self.errors = errors
            self.giftCard = giftCard
        }
    }
}
