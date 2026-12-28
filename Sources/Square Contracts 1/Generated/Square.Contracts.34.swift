public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts1.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Catalog.Search.Request.Create) async throws(Square.Failure) -> Square.SearchCatalogObjectsResponse
        }
    }
}

extension SquareContracts1.Catalog.Search: HTTP.Interface {}

extension SquareContracts1.Catalog.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/catalog/search"
        HTTP.Body.json(SquareContracts1.Catalog.Search.Request.Create.self)
    }
}

extension SquareContracts1.Catalog.Search {
    public enum Request {}
}

extension SquareContracts1.Catalog.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var objectTypes: [SquareContracts1.Catalog.Search.Request.Create.ObjectTypes]?
        public var includeDeletedObjects: Bool?
        public var includeRelatedObjects: Bool?
        public var beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var query: Square.CatalogQuery?
        public var limit: Int64?
        public var includeCategoryPathToRoot: Bool?
        public var includeOptions: Square.IncludeOptions?

        public init(
            cursor: String? = nil,
            objectTypes: [SquareContracts1.Catalog.Search.Request.Create.ObjectTypes]? = nil,
            includeDeletedObjects: Bool? = nil,
            includeRelatedObjects: Bool? = nil,
            beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            query: Square.CatalogQuery? = nil,
            limit: Int64? = nil,
            includeCategoryPathToRoot: Bool? = nil,
            includeOptions: Square.IncludeOptions? = nil
        ) {
            self.cursor = cursor
            self.objectTypes = objectTypes
            self.includeDeletedObjects = includeDeletedObjects
            self.includeRelatedObjects = includeRelatedObjects
            self.beginTime = beginTime
            self.query = query
            self.limit = limit
            self.includeCategoryPathToRoot = includeCategoryPathToRoot
            self.includeOptions = includeOptions
        }
    }
}

extension SquareContracts1.Catalog.Search.Request.Create.ObjectTypes {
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

extension SquareContracts1.Catalog.Search.Request.Create {
    public enum ObjectTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
