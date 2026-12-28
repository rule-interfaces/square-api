public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPayoutEntriesResponse: Hashable, Sendable, JSON.Coded {
        public var payoutEntries: [Square.PayoutEntry]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(payoutEntries: [Square.PayoutEntry]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.payoutEntries = payoutEntries
            self.cursor = cursor
            self.errors = errors
        }
    }
}
