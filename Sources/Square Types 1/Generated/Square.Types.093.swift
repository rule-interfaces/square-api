public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogTimePeriod: Hashable, Sendable, JSON.Coded {
        public var event: String?

        public init(event: String? = nil) {
            self.event = event
        }
    }
}
