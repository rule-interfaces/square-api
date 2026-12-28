public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterValue: Hashable, Sendable, JSON.Coded {
        public var all: [String]?
        public var any: [String]?
        public var none: [String]?

        public init(all: [String]? = nil, any: [String]? = nil, none: [String]? = nil) {
            self.all = all
            self.any = any
            self.none = none
        }
    }
}
