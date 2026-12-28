public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogItemVariation: Hashable, Sendable, JSON.Coded {
        public var itemId: String?
        public var name: String?
        public var sku: String?
        public var upc: String?
        public var ordinal: Int64?
        public var pricingType: Square.CatalogItemVariation.PricingType?
        public var priceMoney: Square.Money?
        public var locationOverrides: [Square.ItemVariationLocationOverrides]?
        public var trackInventory: Bool?
        public var inventoryAlertType: Square.CatalogItemVariation.InventoryAlertType?
        public var inventoryAlertThreshold: Int64?
        public var userData: String?
        public var serviceDuration: Int64?
        public var availableForBooking: Bool?
        public var itemOptionValues: [Square.CatalogItemOptionValueForItemVariation]?
        public var measurementUnitId: String?
        public var sellable: Bool?
        public var stockable: Bool?
        public var imageIds: [String]?
        public var teamMemberIds: [String]?
        public var stockableConversion: Square.CatalogStockConversion?
        public var kitchenName: String?
        public var vendorInformation: [Square.CatalogItemVariationVendorInformation]?

        public init(
            itemId: String? = nil,
            name: String? = nil,
            sku: String? = nil,
            upc: String? = nil,
            ordinal: Int64? = nil,
            pricingType: Square.CatalogItemVariation.PricingType? = nil,
            priceMoney: Square.Money? = nil,
            locationOverrides: [Square.ItemVariationLocationOverrides]? = nil,
            trackInventory: Bool? = nil,
            inventoryAlertType: Square.CatalogItemVariation.InventoryAlertType? = nil,
            inventoryAlertThreshold: Int64? = nil,
            userData: String? = nil,
            serviceDuration: Int64? = nil,
            availableForBooking: Bool? = nil,
            itemOptionValues: [Square.CatalogItemOptionValueForItemVariation]? = nil,
            measurementUnitId: String? = nil,
            sellable: Bool? = nil,
            stockable: Bool? = nil,
            imageIds: [String]? = nil,
            teamMemberIds: [String]? = nil,
            stockableConversion: Square.CatalogStockConversion? = nil,
            kitchenName: String? = nil,
            vendorInformation: [Square.CatalogItemVariationVendorInformation]? = nil
        ) {
            self.itemId = itemId
            self.name = name
            self.sku = sku
            self.upc = upc
            self.ordinal = ordinal
            self.pricingType = pricingType
            self.priceMoney = priceMoney
            self.locationOverrides = locationOverrides
            self.trackInventory = trackInventory
            self.inventoryAlertType = inventoryAlertType
            self.inventoryAlertThreshold = inventoryAlertThreshold
            self.userData = userData
            self.serviceDuration = serviceDuration
            self.availableForBooking = availableForBooking
            self.itemOptionValues = itemOptionValues
            self.measurementUnitId = measurementUnitId
            self.sellable = sellable
            self.stockable = stockable
            self.imageIds = imageIds
            self.teamMemberIds = teamMemberIds
            self.stockableConversion = stockableConversion
            self.kitchenName = kitchenName
            self.vendorInformation = vendorInformation
        }
    }
}

extension Square.CatalogItemVariation.PricingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIXED_PRICING": .fixedPricing
            case "VARIABLE_PRICING": .variablePricing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedPricing: "FIXED_PRICING"
        case .variablePricing: "VARIABLE_PRICING"
        case .other(let value): value
        }
    }
}

extension Square.CatalogItemVariation.InventoryAlertType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "LOW_QUANTITY": .lowQuantity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .lowQuantity: "LOW_QUANTITY"
        case .other(let value): value
        }
    }
}

extension Square.CatalogItemVariation {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedPricing
        case variablePricing
        case other(String)
    }
}

extension Square.CatalogItemVariation {
    public enum InventoryAlertType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case lowQuantity
        case other(String)
    }
}
