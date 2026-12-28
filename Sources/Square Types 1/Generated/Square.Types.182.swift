public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmationOptions: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var body: String
        public var agreeButtonText: String
        public var disagreeButtonText: String?
        public var decision: Square.ConfirmationDecision?

        public init(title: String, body: String, agreeButtonText: String, disagreeButtonText: String? = nil, decision: Square.ConfirmationDecision? = nil) {
            self.title = title
            self.body = body
            self.agreeButtonText = agreeButtonText
            self.disagreeButtonText = disagreeButtonText
            self.decision = decision
        }
    }
}
