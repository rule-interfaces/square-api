public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMerchantsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var merchant: [Square.Merchant]?
        public var cursor: Int64?

        public init(errors: [Square.Error]? = nil, merchant: [Square.Merchant]? = nil, cursor: Int64? = nil) {
            self.errors = errors
            self.merchant = merchant
            self.cursor = cursor
        }
    }
}
