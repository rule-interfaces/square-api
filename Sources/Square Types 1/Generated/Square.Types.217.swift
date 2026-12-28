public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerPreferences: Hashable, Sendable, JSON.Coded {
        public var emailUnsubscribed: Bool?

        public init(emailUnsubscribed: Bool? = nil) {
            self.emailUnsubscribed = emailUnsubscribed
        }
    }
}
