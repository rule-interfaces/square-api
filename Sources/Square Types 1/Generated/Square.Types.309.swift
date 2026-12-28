public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentRecipient: Hashable, Sendable, JSON.Coded {
        public var customerId: String?
        public var displayName: String?
        public var emailAddress: String?
        public var phoneNumber: String?
        public var address: Square.Address?

        public init(customerId: String? = nil, displayName: String? = nil, emailAddress: String? = nil, phoneNumber: String? = nil, address: Square.Address? = nil) {
            self.customerId = customerId
            self.displayName = displayName
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
            self.address = address
        }
    }
}
