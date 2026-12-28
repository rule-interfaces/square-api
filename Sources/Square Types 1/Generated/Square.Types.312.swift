public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FloatNumberRange: Hashable, Sendable, JSON.Coded {
        public var startAt: String?
        public var endAt: String?

        public init(startAt: String? = nil, endAt: String? = nil) {
            self.startAt = startAt
            self.endAt = endAt
        }
    }
}
