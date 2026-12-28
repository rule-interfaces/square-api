public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogItemFoodAndBeverageDetailsDietaryPreference: Hashable, Sendable, JSON.Coded {
        public var type: Square.CatalogItemFoodAndBeverageDetailsDietaryPreference.TypeValue?
        public var standardName: Square.CatalogItemFoodAndBeverageDetailsDietaryPreference.StandardName?
        public var customName: String?

        public init(
            type: Square.CatalogItemFoodAndBeverageDetailsDietaryPreference.TypeValue? = nil,
            standardName: Square.CatalogItemFoodAndBeverageDetailsDietaryPreference.StandardName? = nil,
            customName: String? = nil
        ) {
            self.type = type
            self.standardName = standardName
            self.customName = customName
        }
    }
}

extension Square.CatalogItemFoodAndBeverageDetailsDietaryPreference.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "CUSTOM": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .custom: "CUSTOM"
        case .other(let value): value
        }
    }
}

extension Square.CatalogItemFoodAndBeverageDetailsDietaryPreference.StandardName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAIRY_FREE": .dairyFree
            case "GLUTEN_FREE": .glutenFree
            case "HALAL": .halal
            case "KOSHER": .kosher
            case "NUT_FREE": .nutFree
            case "VEGAN": .vegan
            case "VEGETARIAN": .vegetarian
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dairyFree: "DAIRY_FREE"
        case .glutenFree: "GLUTEN_FREE"
        case .halal: "HALAL"
        case .kosher: "KOSHER"
        case .nutFree: "NUT_FREE"
        case .vegan: "VEGAN"
        case .vegetarian: "VEGETARIAN"
        case .other(let value): value
        }
    }
}

extension Square.CatalogItemFoodAndBeverageDetailsDietaryPreference {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case custom
        case other(String)
    }
}

extension Square.CatalogItemFoodAndBeverageDetailsDietaryPreference {
    public enum StandardName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dairyFree
        case glutenFree
        case halal
        case kosher
        case nutFree
        case vegan
        case vegetarian
        case other(String)
    }
}
