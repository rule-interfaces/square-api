public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogItem: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var abbreviation: String?
        public var labelColor: String?
        public var isTaxable: Bool?
        public var categoryId: String?
        public var buyerFacingName: String?
        public var taxIds: [String]?
        public var modifierListInfo: [Square.CatalogItemModifierListInfo]?
        public var variations: [Square.CatalogObject]?
        public var productType: Square.CatalogItem.ProductType?
        public var skipModifierScreen: Bool?
        public var itemOptions: [Square.CatalogItemOptionForItem]?
        public var ecomUri: String?
        public var ecomImageUris: [String]?
        public var imageIds: [String]?
        public var sortName: String?
        public var categories: [Square.CatalogObjectCategory]?
        public var descriptionHtml: String?
        public var descriptionPlaintext: String?
        public var kitchenName: String?
        public var channels: [String]?
        public var isArchived: Bool?
        public var ecomSeoData: Square.CatalogEcomSeoData?
        public var foodAndBeverageDetails: Square.CatalogItemFoodAndBeverageDetails?
        public var reportingCategory: Square.CatalogObjectCategory?
        public var isAlcoholic: Bool?

        public init(
            name: String? = nil,
            description: String? = nil,
            abbreviation: String? = nil,
            labelColor: String? = nil,
            isTaxable: Bool? = nil,
            categoryId: String? = nil,
            buyerFacingName: String? = nil,
            taxIds: [String]? = nil,
            modifierListInfo: [Square.CatalogItemModifierListInfo]? = nil,
            variations: [Square.CatalogObject]? = nil,
            productType: Square.CatalogItem.ProductType? = nil,
            skipModifierScreen: Bool? = nil,
            itemOptions: [Square.CatalogItemOptionForItem]? = nil,
            ecomUri: String? = nil,
            ecomImageUris: [String]? = nil,
            imageIds: [String]? = nil,
            sortName: String? = nil,
            categories: [Square.CatalogObjectCategory]? = nil,
            descriptionHtml: String? = nil,
            descriptionPlaintext: String? = nil,
            kitchenName: String? = nil,
            channels: [String]? = nil,
            isArchived: Bool? = nil,
            ecomSeoData: Square.CatalogEcomSeoData? = nil,
            foodAndBeverageDetails: Square.CatalogItemFoodAndBeverageDetails? = nil,
            reportingCategory: Square.CatalogObjectCategory? = nil,
            isAlcoholic: Bool? = nil
        ) {
            self.name = name
            self.description = description
            self.abbreviation = abbreviation
            self.labelColor = labelColor
            self.isTaxable = isTaxable
            self.categoryId = categoryId
            self.buyerFacingName = buyerFacingName
            self.taxIds = taxIds
            self.modifierListInfo = modifierListInfo
            self.variations = variations
            self.productType = productType
            self.skipModifierScreen = skipModifierScreen
            self.itemOptions = itemOptions
            self.ecomUri = ecomUri
            self.ecomImageUris = ecomImageUris
            self.imageIds = imageIds
            self.sortName = sortName
            self.categories = categories
            self.descriptionHtml = descriptionHtml
            self.descriptionPlaintext = descriptionPlaintext
            self.kitchenName = kitchenName
            self.channels = channels
            self.isArchived = isArchived
            self.ecomSeoData = ecomSeoData
            self.foodAndBeverageDetails = foodAndBeverageDetails
            self.reportingCategory = reportingCategory
            self.isAlcoholic = isAlcoholic
        }
    }
}

extension Square.CatalogItem.ProductType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REGULAR": .regular
            case "GIFT_CARD": .giftCard
            case "APPOINTMENTS_SERVICE": .appointmentsService
            case "FOOD_AND_BEV": .foodAndBev
            case "EVENT": .event
            case "DIGITAL": .digital
            case "DONATION": .donation
            case "LEGACY_SQUARE_ONLINE_SERVICE": .legacySquareOnlineService
            case "LEGACY_SQUARE_ONLINE_MEMBERSHIP": .legacySquareOnlineMembership
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .regular: "REGULAR"
        case .giftCard: "GIFT_CARD"
        case .appointmentsService: "APPOINTMENTS_SERVICE"
        case .foodAndBev: "FOOD_AND_BEV"
        case .event: "EVENT"
        case .digital: "DIGITAL"
        case .donation: "DONATION"
        case .legacySquareOnlineService: "LEGACY_SQUARE_ONLINE_SERVICE"
        case .legacySquareOnlineMembership: "LEGACY_SQUARE_ONLINE_MEMBERSHIP"
        case .other(let value): value
        }
    }
}

extension Square.CatalogItem {
    public enum ProductType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regular
        case giftCard
        case appointmentsService
        case foodAndBev
        case event
        case digital
        case donation
        case legacySquareOnlineService
        case legacySquareOnlineMembership
        case other(String)
    }
}
