public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogItemOptionValue: Hashable, Sendable, JSON.Coded {
        public var itemOptionId: String?
        public var name: String?
        public var description: String?
        public var color: String?
        public var ordinal: Int64?

        public init(itemOptionId: String? = nil, name: String? = nil, description: String? = nil, color: String? = nil, ordinal: Int64? = nil) {
            self.itemOptionId = itemOptionId
            self.name = name
            self.description = description
            self.color = color
            self.ordinal = ordinal
        }
    }
}
