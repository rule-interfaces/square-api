public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUpdateCustomerData: Hashable, Sendable, JSON.Coded {
        public var givenName: String?
        public var familyName: String?
        public var companyName: String?
        public var nickname: String?
        public var emailAddress: String?
        public var address: Square.Address?
        public var phoneNumber: String?
        public var referenceId: String?
        public var note: String?
        public var birthday: String?
        public var taxIds: Square.CustomerTaxIds?
        public var version: Int64?

        public init(
            givenName: String? = nil,
            familyName: String? = nil,
            companyName: String? = nil,
            nickname: String? = nil,
            emailAddress: String? = nil,
            address: Square.Address? = nil,
            phoneNumber: String? = nil,
            referenceId: String? = nil,
            note: String? = nil,
            birthday: String? = nil,
            taxIds: Square.CustomerTaxIds? = nil,
            version: Int64? = nil
        ) {
            self.givenName = givenName
            self.familyName = familyName
            self.companyName = companyName
            self.nickname = nickname
            self.emailAddress = emailAddress
            self.address = address
            self.phoneNumber = phoneNumber
            self.referenceId = referenceId
            self.note = note
            self.birthday = birthday
            self.taxIds = taxIds
            self.version = version
        }
    }
}
