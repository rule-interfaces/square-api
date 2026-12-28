public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogObject: Hashable, Sendable, JSON.Coded {
        public var type: Square.CatalogObject.TypeValue
        public var id: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: Int64?
        public var isDeleted: Bool?
        public var customAttributeValues: [String: Square.CatalogCustomAttributeValue]?
        public var catalogV1Ids: [Square.CatalogV1Id]?
        public var presentAtAllLocations: Bool?
        public var presentAtLocationIds: [String]?
        public var absentAtLocationIds: [String]?
        public var itemData: Square.CatalogItem?
        public var categoryData: Square.CatalogCategory?
        public var itemVariationData: Square.CatalogItemVariation?
        public var taxData: Square.CatalogTax?
        public var discountData: Square.CatalogDiscount?
        public var modifierListData: Square.CatalogModifierList?
        public var modifierData: Square.CatalogModifier?
        public var timePeriodData: Square.CatalogTimePeriod?
        public var productSetData: Square.CatalogProductSet?
        public var pricingRuleData: Square.CatalogPricingRule?
        public var imageData: Square.CatalogImage?
        public var measurementUnitData: Square.CatalogMeasurementUnit?
        public var subscriptionPlanData: Square.CatalogSubscriptionPlan?
        public var itemOptionData: Square.CatalogItemOption?
        public var itemOptionValueData: Square.CatalogItemOptionValue?
        public var customAttributeDefinitionData: Square.CatalogCustomAttributeDefinition?
        public var quickAmountsSettingsData: Square.CatalogQuickAmountsSettings?
        public var subscriptionPlanVariationData: Square.CatalogSubscriptionPlanVariation?
        public var availabilityPeriodData: Square.CatalogAvailabilityPeriod?

        @inline(never)
        public init(
            type: Square.CatalogObject.TypeValue,
            id: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: Int64? = nil,
            isDeleted: Bool? = nil,
            customAttributeValues: [String: Square.CatalogCustomAttributeValue]? = nil,
            catalogV1Ids: [Square.CatalogV1Id]? = nil,
            presentAtAllLocations: Bool? = nil,
            presentAtLocationIds: [String]? = nil,
            absentAtLocationIds: [String]? = nil,
            itemData: Square.CatalogItem? = nil,
            categoryData: Square.CatalogCategory? = nil,
            itemVariationData: Square.CatalogItemVariation? = nil,
            taxData: Square.CatalogTax? = nil,
            discountData: Square.CatalogDiscount? = nil,
            modifierListData: Square.CatalogModifierList? = nil,
            modifierData: Square.CatalogModifier? = nil,
            timePeriodData: Square.CatalogTimePeriod? = nil,
            productSetData: Square.CatalogProductSet? = nil,
            pricingRuleData: Square.CatalogPricingRule? = nil,
            imageData: Square.CatalogImage? = nil,
            measurementUnitData: Square.CatalogMeasurementUnit? = nil,
            subscriptionPlanData: Square.CatalogSubscriptionPlan? = nil,
            itemOptionData: Square.CatalogItemOption? = nil,
            itemOptionValueData: Square.CatalogItemOptionValue? = nil,
            customAttributeDefinitionData: Square.CatalogCustomAttributeDefinition? = nil,
            quickAmountsSettingsData: Square.CatalogQuickAmountsSettings? = nil,
            subscriptionPlanVariationData: Square.CatalogSubscriptionPlanVariation? = nil,
            availabilityPeriodData: Square.CatalogAvailabilityPeriod? = nil
        ) {
            self.type = type
            self.id = id
            self.updatedAt = updatedAt
            self.version = version
            self.isDeleted = isDeleted
            self.customAttributeValues = customAttributeValues
            self.catalogV1Ids = catalogV1Ids
            self.presentAtAllLocations = presentAtAllLocations
            self.presentAtLocationIds = presentAtLocationIds
            self.absentAtLocationIds = absentAtLocationIds
            self.itemData = itemData
            self.categoryData = categoryData
            self.itemVariationData = itemVariationData
            self.taxData = taxData
            self.discountData = discountData
            self.modifierListData = modifierListData
            self.modifierData = modifierData
            self.timePeriodData = timePeriodData
            self.productSetData = productSetData
            self.pricingRuleData = pricingRuleData
            self.imageData = imageData
            self.measurementUnitData = measurementUnitData
            self.subscriptionPlanData = subscriptionPlanData
            self.itemOptionData = itemOptionData
            self.itemOptionValueData = itemOptionValueData
            self.customAttributeDefinitionData = customAttributeDefinitionData
            self.quickAmountsSettingsData = quickAmountsSettingsData
            self.subscriptionPlanVariationData = subscriptionPlanVariationData
            self.availabilityPeriodData = availabilityPeriodData
        }
    }
}

extension Square.CatalogObject.TypeValue {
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

extension Square.CatalogObject {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
