public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceRecipient: Hashable, Sendable, JSON.Coded {
        public var customerId: String?
        public var givenName: String?
        public var familyName: String?
        public var emailAddress: String?
        public var address: Square.Address?
        public var phoneNumber: String?
        public var companyName: String?
        public var taxIds: Square.InvoiceRecipientTaxIds?

        public init(
            customerId: String? = nil,
            givenName: String? = nil,
            familyName: String? = nil,
            emailAddress: String? = nil,
            address: Square.Address? = nil,
            phoneNumber: String? = nil,
            companyName: String? = nil,
            taxIds: Square.InvoiceRecipientTaxIds? = nil
        ) {
            self.customerId = customerId
            self.givenName = givenName
            self.familyName = familyName
            self.emailAddress = emailAddress
            self.address = address
            self.phoneNumber = phoneNumber
            self.companyName = companyName
            self.taxIds = taxIds
        }
    }
}
