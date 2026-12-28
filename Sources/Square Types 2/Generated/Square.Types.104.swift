public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTransactionsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var transactions: [Square.Transaction]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, transactions: [Square.Transaction]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.transactions = transactions
            self.cursor = cursor
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveTransactionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var transaction: Square.Transaction?

        public init(errors: [Square.Error]? = nil, transaction: Square.Transaction? = nil) {
            self.errors = errors
            self.transaction = transaction
        }
    }
}
