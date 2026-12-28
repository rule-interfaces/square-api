public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogCustomAttributeDefinition: Hashable, Sendable, JSON.Coded {
        public var type: Square.CatalogCustomAttributeDefinition.TypeValue
        public var name: String
        public var allowedObjectTypes: [Square.CatalogCustomAttributeDefinition.AllowedObjectTypes]
        public var description: String?
        public var sourceApplication: Square.SourceApplication?
        public var sellerVisibility: Square.CatalogCustomAttributeDefinition.SellerVisibility?
        public var appVisibility: Square.CatalogCustomAttributeDefinition.AppVisibility?
        public var stringConfig: Square.CatalogCustomAttributeDefinitionStringConfig?
        public var numberConfig: Square.CatalogCustomAttributeDefinitionNumberConfig?
        public var selectionConfig: Square.CatalogCustomAttributeDefinitionSelectionConfig?
        public var customAttributeUsageCount: Int64?
        public var key: String?

        public init(
            type: Square.CatalogCustomAttributeDefinition.TypeValue,
            name: String,
            allowedObjectTypes: [Square.CatalogCustomAttributeDefinition.AllowedObjectTypes],
            description: String? = nil,
            sourceApplication: Square.SourceApplication? = nil,
            sellerVisibility: Square.CatalogCustomAttributeDefinition.SellerVisibility? = nil,
            appVisibility: Square.CatalogCustomAttributeDefinition.AppVisibility? = nil,
            stringConfig: Square.CatalogCustomAttributeDefinitionStringConfig? = nil,
            numberConfig: Square.CatalogCustomAttributeDefinitionNumberConfig? = nil,
            selectionConfig: Square.CatalogCustomAttributeDefinitionSelectionConfig? = nil,
            customAttributeUsageCount: Int64? = nil,
            key: String? = nil
        ) {
            self.type = type
            self.name = name
            self.allowedObjectTypes = allowedObjectTypes
            self.description = description
            self.sourceApplication = sourceApplication
            self.sellerVisibility = sellerVisibility
            self.appVisibility = appVisibility
            self.stringConfig = stringConfig
            self.numberConfig = numberConfig
            self.selectionConfig = selectionConfig
            self.customAttributeUsageCount = customAttributeUsageCount
            self.key = key
        }
    }
}

extension Square.CatalogCustomAttributeDefinition.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STRING": .string
            case "BOOLEAN": .boolean
            case "NUMBER": .number
            case "SELECTION": .selection
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "STRING"
        case .boolean: "BOOLEAN"
        case .number: "NUMBER"
        case .selection: "SELECTION"
        case .other(let value): value
        }
    }
}

extension Square.CatalogCustomAttributeDefinition.AllowedObjectTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ITEM": .item
            case "IMAGE": .image
            case "CATEGORY": .category
            case "ITEM_VARIATION": .itemVariation
            case "TAX": .tax
            case "DISCOUNT": .discount
            case "MODIFIER_LIST": .modifierList
            case "MODIFIER": .modifier
            case "PRICING_RULE": .pricingRule
            case "PRODUCT_SET": .productSet
            case "TIME_PERIOD": .timePeriod
            case "MEASUREMENT_UNIT": .measurementUnit
            case "SUBSCRIPTION_PLAN_VARIATION": .subscriptionPlanVariation
            case "ITEM_OPTION": .itemOption
            case "ITEM_OPTION_VAL": .itemOptionVal
            case "CUSTOM_ATTRIBUTE_DEFINITION": .customAttributeDefinition
            case "QUICK_AMOUNTS_SETTINGS": .quickAmountsSettings
            case "SUBSCRIPTION_PLAN": .subscriptionPlan
            case "AVAILABILITY_PERIOD": .availabilityPeriod
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .item: "ITEM"
        case .image: "IMAGE"
        case .category: "CATEGORY"
        case .itemVariation: "ITEM_VARIATION"
        case .tax: "TAX"
        case .discount: "DISCOUNT"
        case .modifierList: "MODIFIER_LIST"
        case .modifier: "MODIFIER"
        case .pricingRule: "PRICING_RULE"
        case .productSet: "PRODUCT_SET"
        case .timePeriod: "TIME_PERIOD"
        case .measurementUnit: "MEASUREMENT_UNIT"
        case .subscriptionPlanVariation: "SUBSCRIPTION_PLAN_VARIATION"
        case .itemOption: "ITEM_OPTION"
        case .itemOptionVal: "ITEM_OPTION_VAL"
        case .customAttributeDefinition: "CUSTOM_ATTRIBUTE_DEFINITION"
        case .quickAmountsSettings: "QUICK_AMOUNTS_SETTINGS"
        case .subscriptionPlan: "SUBSCRIPTION_PLAN"
        case .availabilityPeriod: "AVAILABILITY_PERIOD"
        case .other(let value): value
        }
    }
}

extension Square.CatalogCustomAttributeDefinition.SellerVisibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SELLER_VISIBILITY_HIDDEN": .sellerVisibilityHidden
            case "SELLER_VISIBILITY_READ_WRITE_VALUES": .sellerVisibilityReadWriteValues
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sellerVisibilityHidden: "SELLER_VISIBILITY_HIDDEN"
        case .sellerVisibilityReadWriteValues: "SELLER_VISIBILITY_READ_WRITE_VALUES"
        case .other(let value): value
        }
    }
}

extension Square.CatalogCustomAttributeDefinition.AppVisibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP_VISIBILITY_HIDDEN": .appVisibilityHidden
            case "APP_VISIBILITY_READ_ONLY": .appVisibilityReadOnly
            case "APP_VISIBILITY_READ_WRITE_VALUES": .appVisibilityReadWriteValues
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appVisibilityHidden: "APP_VISIBILITY_HIDDEN"
        case .appVisibilityReadOnly: "APP_VISIBILITY_READ_ONLY"
        case .appVisibilityReadWriteValues: "APP_VISIBILITY_READ_WRITE_VALUES"
        case .other(let value): value
        }
    }
}

extension Square.CatalogCustomAttributeDefinition {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case boolean
        case number
        case selection
        case other(String)
    }
}

extension Square.CatalogCustomAttributeDefinition {
    public enum AllowedObjectTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case item
        case image
        case category
        case itemVariation
        case tax
        case discount
        case modifierList
        case modifier
        case pricingRule
        case productSet
        case timePeriod
        case measurementUnit
        case subscriptionPlanVariation
        case itemOption
        case itemOptionVal
        case customAttributeDefinition
        case quickAmountsSettings
        case subscriptionPlan
        case availabilityPeriod
        case other(String)
    }
}

extension Square.CatalogCustomAttributeDefinition {
    public enum SellerVisibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sellerVisibilityHidden
        case sellerVisibilityReadWriteValues
        case other(String)
    }
}

extension Square.CatalogCustomAttributeDefinition {
    public enum AppVisibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appVisibilityHidden
        case appVisibilityReadOnly
        case appVisibilityReadWriteValues
        case other(String)
    }
}
