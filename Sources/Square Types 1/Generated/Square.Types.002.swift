public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBankAccountResponse: Hashable, Sendable, JSON.Coded {
        public var bankAccount: Square.BankAccount?
        public var errors: [Square.Error]?

        public init(bankAccount: Square.BankAccount? = nil, errors: [Square.Error]? = nil) {
            self.bankAccount = bankAccount
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisableBankAccountResponse: Hashable, Sendable, JSON.Coded {
        public var bankAccount: Square.BankAccount?
        public var errors: [Square.Error]?

        public init(bankAccount: Square.BankAccount? = nil, errors: [Square.Error]? = nil) {
            self.bankAccount = bankAccount
            self.errors = errors
        }
    }
}
