public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomField: Hashable, Sendable, JSON.Coded {
        public var title: String

        public init(title: String) {
            self.title = title
        }
    }
}
