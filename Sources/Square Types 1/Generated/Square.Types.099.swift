public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogQuerySortedAttribute: Hashable, Sendable, JSON.Coded {
        public var attributeName: String
        public var initialAttributeValue: String?
        public var sortOrder: Square.CatalogQuerySortedAttribute.SortOrder?

        public init(attributeName: String, initialAttributeValue: String? = nil, sortOrder: Square.CatalogQuerySortedAttribute.SortOrder? = nil) {
            self.attributeName = attributeName
            self.initialAttributeValue = initialAttributeValue
            self.sortOrder = sortOrder
        }
    }
}

extension Square.CatalogQuerySortedAttribute.SortOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DESC": .desc
            case "ASC": .asc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .desc: "DESC"
        case .asc: "ASC"
        case .other(let value): value
        }
    }
}

extension Square.CatalogQuerySortedAttribute {
    public enum SortOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desc
        case asc
        case other(String)
    }
}
