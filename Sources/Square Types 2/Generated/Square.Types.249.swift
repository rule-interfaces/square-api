public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogItemOption: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var displayName: String?
        public var description: String?
        public var showColors: Bool?
        public var values: [Square.CatalogObject]?

        public init(name: String? = nil, displayName: String? = nil, description: String? = nil, showColors: Bool? = nil, values: [Square.CatalogObject]? = nil) {
            self.name = name
            self.displayName = displayName
            self.description = description
            self.showColors = showColors
            self.values = values
        }
    }
}
