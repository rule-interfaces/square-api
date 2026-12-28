public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchOrdersSourceFilter: Hashable, Sendable, JSON.Coded {
        public var sourceNames: [String]?

        public init(sourceNames: [String]? = nil) {
            self.sourceNames = sourceNames
        }
    }
}
