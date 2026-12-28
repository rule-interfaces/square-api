public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorContact: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var emailAddress: String?
        public var phoneNumber: String?
        public var removed: Bool?
        public var ordinal: Int64?

        public init(id: String? = nil, name: String? = nil, emailAddress: String? = nil, phoneNumber: String? = nil, removed: Bool? = nil, ordinal: Int64? = nil) {
            self.id = id
            self.name = name
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
            self.removed = removed
            self.ordinal = ordinal
        }
    }
}
