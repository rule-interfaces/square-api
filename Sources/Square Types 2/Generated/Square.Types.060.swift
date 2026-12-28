public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListGiftCardActivitiesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var giftCardActivities: [Square.GiftCardActivity]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, giftCardActivities: [Square.GiftCardActivity]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.giftCardActivities = giftCardActivities
            self.cursor = cursor
        }
    }
}
