public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemVariationLocationOverrides: Hashable, Sendable, JSON.Coded {
        public var locationId: String?
        public var priceMoney: Square.Money?
        public var pricingType: Square.ItemVariationLocationOverrides.PricingType?
        public var trackInventory: Bool?
        public var inventoryAlertType: Square.ItemVariationLocationOverrides.InventoryAlertType?
        public var inventoryAlertThreshold: Int64?
        public var soldOut: Bool?
        public var soldOutValidUntil: String?

        public init(
            locationId: String? = nil,
            priceMoney: Square.Money? = nil,
            pricingType: Square.ItemVariationLocationOverrides.PricingType? = nil,
            trackInventory: Bool? = nil,
            inventoryAlertType: Square.ItemVariationLocationOverrides.InventoryAlertType? = nil,
            inventoryAlertThreshold: Int64? = nil,
            soldOut: Bool? = nil,
            soldOutValidUntil: String? = nil
        ) {
            self.locationId = locationId
            self.priceMoney = priceMoney
            self.pricingType = pricingType
            self.trackInventory = trackInventory
            self.inventoryAlertType = inventoryAlertType
            self.inventoryAlertThreshold = inventoryAlertThreshold
            self.soldOut = soldOut
            self.soldOutValidUntil = soldOutValidUntil
        }
    }
}

extension Square.ItemVariationLocationOverrides.PricingType {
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

extension Square.ItemVariationLocationOverrides.InventoryAlertType {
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

extension Square.ItemVariationLocationOverrides {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedPricing
        case variablePricing
        case other(String)
    }
}

extension Square.ItemVariationLocationOverrides {
    public enum InventoryAlertType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case lowQuantity
        case other(String)
    }
}
