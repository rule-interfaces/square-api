public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmationDecision: Hashable, Sendable, JSON.Coded {
        public var hasAgreed: Bool?

        public init(hasAgreed: Bool? = nil) {
            self.hasAgreed = hasAgreed
        }
    }
}
