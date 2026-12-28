public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBankAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var bankAccounts: [Square.BankAccount]?
        public var errors: [Square.Error]?
        public var cursor: String?

        public init(bankAccounts: [Square.BankAccount]? = nil, errors: [Square.Error]? = nil, cursor: String? = nil) {
            self.bankAccounts = bankAccounts
            self.errors = errors
            self.cursor = cursor
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchAvailabilityQuery: Hashable, Sendable, JSON.Coded {
        public var filter: Square.SearchAvailabilityFilter

        public init(filter: Square.SearchAvailabilityFilter) {
            self.filter = filter
        }
    }
}
