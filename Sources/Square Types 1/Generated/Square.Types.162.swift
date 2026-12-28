public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderSource: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}
