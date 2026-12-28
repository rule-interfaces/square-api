public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyProgramExpirationPolicy: Hashable, Sendable, JSON.Coded {
        public var expirationDuration: String

        public init(expirationDuration: String) {
            self.expirationDuration = expirationDuration
        }
    }
}
