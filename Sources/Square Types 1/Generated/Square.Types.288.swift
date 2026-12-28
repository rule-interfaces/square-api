public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelectOption: Hashable, Sendable, JSON.Coded {
        public var referenceId: String
        public var title: String

        public init(referenceId: String, title: String) {
            self.referenceId = referenceId
            self.title = title
        }
    }
}
