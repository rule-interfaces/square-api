public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogItemFoodAndBeverageDetailsIngredient: Hashable, Sendable, JSON.Coded {
        public var type: Square.CatalogItemFoodAndBeverageDetailsIngredient.TypeValue?
        public var standardName: Square.CatalogItemFoodAndBeverageDetailsIngredient.StandardName?
        public var customName: String?

        public init(
            type: Square.CatalogItemFoodAndBeverageDetailsIngredient.TypeValue? = nil,
            standardName: Square.CatalogItemFoodAndBeverageDetailsIngredient.StandardName? = nil,
            customName: String? = nil
        ) {
            self.type = type
            self.standardName = standardName
            self.customName = customName
        }
    }
}

extension Square.CatalogItemFoodAndBeverageDetailsIngredient.TypeValue {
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

extension Square.CatalogItemFoodAndBeverageDetailsIngredient.StandardName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CELERY": .celery
            case "CRUSTACEANS": .crustaceans
            case "EGGS": .eggs
            case "FISH": .fish
            case "GLUTEN": .gluten
            case "LUPIN": .lupin
            case "MILK": .milk
            case "MOLLUSCS": .molluscs
            case "MUSTARD": .mustard
            case "PEANUTS": .peanuts
            case "SESAME": .sesame
            case "SOY": .soy
            case "SULPHITES": .sulphites
            case "TREE_NUTS": .treeNuts
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .celery: "CELERY"
        case .crustaceans: "CRUSTACEANS"
        case .eggs: "EGGS"
        case .fish: "FISH"
        case .gluten: "GLUTEN"
        case .lupin: "LUPIN"
        case .milk: "MILK"
        case .molluscs: "MOLLUSCS"
        case .mustard: "MUSTARD"
        case .peanuts: "PEANUTS"
        case .sesame: "SESAME"
        case .soy: "SOY"
        case .sulphites: "SULPHITES"
        case .treeNuts: "TREE_NUTS"
        case .other(let value): value
        }
    }
}

extension Square.CatalogItemFoodAndBeverageDetailsIngredient {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case custom
        case other(String)
    }
}

extension Square.CatalogItemFoodAndBeverageDetailsIngredient {
    public enum StandardName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case celery
        case crustaceans
        case eggs
        case fish
        case gluten
        case lupin
        case milk
        case molluscs
        case mustard
        case peanuts
        case sesame
        case soy
        case sulphites
        case treeNuts
        case other(String)
    }
}
