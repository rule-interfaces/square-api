public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountPaymentDetails: Hashable, Sendable, JSON.Coded {
        public var bankName: String?
        public var transferType: String?
        public var accountOwnershipType: String?
        public var fingerprint: String?
        public var country: String?
        public var statementDescription: String?
        public var achDetails: Square.ACHDetails?
        public var errors: [Square.Error]?

        public init(
            bankName: String? = nil,
            transferType: String? = nil,
            accountOwnershipType: String? = nil,
            fingerprint: String? = nil,
            country: String? = nil,
            statementDescription: String? = nil,
            achDetails: Square.ACHDetails? = nil,
            errors: [Square.Error]? = nil
        ) {
            self.bankName = bankName
            self.transferType = transferType
            self.accountOwnershipType = accountOwnershipType
            self.fingerprint = fingerprint
            self.country = country
            self.statementDescription = statementDescription
            self.achDetails = achDetails
            self.errors = errors
        }
    }
}
