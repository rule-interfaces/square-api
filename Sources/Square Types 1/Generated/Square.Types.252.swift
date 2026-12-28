public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ACHDetails: Hashable, Sendable, JSON.Coded {
        public var routingNumber: String?
        public var accountNumberSuffix: String?
        public var accountType: String?

        public init(routingNumber: String? = nil, accountNumberSuffix: String? = nil, accountType: String? = nil) {
            self.routingNumber = routingNumber
            self.accountNumberSuffix = accountNumberSuffix
            self.accountType = accountType
        }
    }
}
