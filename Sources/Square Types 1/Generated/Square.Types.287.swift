public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectedData: Hashable, Sendable, JSON.Coded {
        public var inputText: String?

        public init(inputText: String? = nil) {
            self.inputText = inputText
        }
    }
}
