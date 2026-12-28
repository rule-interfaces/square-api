public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClearpayDetails: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String?

        public init(emailAddress: String? = nil) {
            self.emailAddress = emailAddress
        }
    }
}
