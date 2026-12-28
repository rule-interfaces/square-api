public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBankAccountByV1IdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var bankAccount: Square.BankAccount?

        public init(errors: [Square.Error]? = nil, bankAccount: Square.BankAccount? = nil) {
            self.errors = errors
            self.bankAccount = bankAccount
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBankAccountResponse: Hashable, Sendable, JSON.Coded {
        public var bankAccount: Square.BankAccount?
        public var errors: [Square.Error]?

        public init(bankAccount: Square.BankAccount? = nil, errors: [Square.Error]? = nil) {
            self.bankAccount = bankAccount
            self.errors = errors
        }
    }
}
