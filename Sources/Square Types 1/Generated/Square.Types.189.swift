public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalRefundQuerySort: Hashable, Sendable, JSON.Coded {
        public var sortOrder: String?

        public init(sortOrder: String? = nil) {
            self.sortOrder = sortOrder
        }
    }
}
