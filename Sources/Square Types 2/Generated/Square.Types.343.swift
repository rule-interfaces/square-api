public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationDetailsCardRefundDetails: Hashable, Sendable, JSON.Coded {
        public var card: Square.Card?
        public var entryMethod: String?
        public var authResultCode: String?

        @inline(never)
        public init(card: Square.Card? = nil, entryMethod: String? = nil, authResultCode: String? = nil) {
            self.card = card
            self.entryMethod = entryMethod
            self.authResultCode = authResultCode
        }
    }
}
