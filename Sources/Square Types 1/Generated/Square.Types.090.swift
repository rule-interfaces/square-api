public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogCategory: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var imageIds: [String]?
        public var categoryType: Square.CatalogCategory.CategoryType?
        public var parentCategory: Square.CatalogObjectCategory?
        public var isTopLevel: Bool?
        public var channels: [String]?
        public var availabilityPeriodIds: [String]?
        public var onlineVisibility: Bool?
        public var rootCategory: String?
        public var ecomSeoData: Square.CatalogEcomSeoData?
        public var pathToRoot: [Square.CategoryPathToRootNode]?

        public init(
            name: String? = nil,
            imageIds: [String]? = nil,
            categoryType: Square.CatalogCategory.CategoryType? = nil,
            parentCategory: Square.CatalogObjectCategory? = nil,
            isTopLevel: Bool? = nil,
            channels: [String]? = nil,
            availabilityPeriodIds: [String]? = nil,
            onlineVisibility: Bool? = nil,
            rootCategory: String? = nil,
            ecomSeoData: Square.CatalogEcomSeoData? = nil,
            pathToRoot: [Square.CategoryPathToRootNode]? = nil
        ) {
            self.name = name
            self.imageIds = imageIds
            self.categoryType = categoryType
            self.parentCategory = parentCategory
            self.isTopLevel = isTopLevel
            self.channels = channels
            self.availabilityPeriodIds = availabilityPeriodIds
            self.onlineVisibility = onlineVisibility
            self.rootCategory = rootCategory
            self.ecomSeoData = ecomSeoData
            self.pathToRoot = pathToRoot
        }
    }
}

extension Square.CatalogCategory.CategoryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REGULAR_CATEGORY": .regularCategory
            case "MENU_CATEGORY": .menuCategory
            case "KITCHEN_CATEGORY": .kitchenCategory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .regularCategory: "REGULAR_CATEGORY"
        case .menuCategory: "MENU_CATEGORY"
        case .kitchenCategory: "KITCHEN_CATEGORY"
        case .other(let value): value
        }
    }
}

extension Square.CatalogCategory {
    public enum CategoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regularCategory
        case menuCategory
        case kitchenCategory
        case other(String)
    }
}
