public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts1.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SearchCatalogItems: SearchCatalogItems.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Catalog.SearchCatalogItems.Request.Create) async throws(Square.Failure) -> Square.SearchCatalogItemsResponse
        }
    }
}

extension SquareContracts1.Catalog.SearchCatalogItems: HTTP.Interface {}

extension SquareContracts1.Catalog.SearchCatalogItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/catalog/search-catalog-items"
        HTTP.Body.json(SquareContracts1.Catalog.SearchCatalogItems.Request.Create.self)
    }
}

extension SquareContracts1.Catalog.SearchCatalogItems {
    public enum Request {}
}

extension SquareContracts1.Catalog.SearchCatalogItems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var textFilter: String?
        public var categoryIds: [String]?
        public var stockLevels: [SquareContracts1.Catalog.SearchCatalogItems.Request.Create.StockLevels]?
        public var enabledLocationIds: [String]?
        public var cursor: String?
        public var limit: Int64?
        public var sortOrder: SquareContracts1.Catalog.SearchCatalogItems.Request.Create.SortOrder?
        public var productTypes: [SquareContracts1.Catalog.SearchCatalogItems.Request.Create.ProductTypes]?
        public var customAttributeFilters: [Square.CustomAttributeFilter]?
        public var archivedState: SquareContracts1.Catalog.SearchCatalogItems.Request.Create.ArchivedState?
        public var includeOptions: Square.IncludeOptions?

        public init(
            textFilter: String? = nil,
            categoryIds: [String]? = nil,
            stockLevels: [SquareContracts1.Catalog.SearchCatalogItems.Request.Create.StockLevels]? = nil,
            enabledLocationIds: [String]? = nil,
            cursor: String? = nil,
            limit: Int64? = nil,
            sortOrder: SquareContracts1.Catalog.SearchCatalogItems.Request.Create.SortOrder? = nil,
            productTypes: [SquareContracts1.Catalog.SearchCatalogItems.Request.Create.ProductTypes]? = nil,
            customAttributeFilters: [Square.CustomAttributeFilter]? = nil,
            archivedState: SquareContracts1.Catalog.SearchCatalogItems.Request.Create.ArchivedState? = nil,
            includeOptions: Square.IncludeOptions? = nil
        ) {
            self.textFilter = textFilter
            self.categoryIds = categoryIds
            self.stockLevels = stockLevels
            self.enabledLocationIds = enabledLocationIds
            self.cursor = cursor
            self.limit = limit
            self.sortOrder = sortOrder
            self.productTypes = productTypes
            self.customAttributeFilters = customAttributeFilters
            self.archivedState = archivedState
            self.includeOptions = includeOptions
        }
    }
}

extension SquareContracts1.Catalog.SearchCatalogItems.Request.Create.StockLevels {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OUT": .out
            case "LOW": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .out: "OUT"
        case .low: "LOW"
        case .other(let value): value
        }
    }
}

extension SquareContracts1.Catalog.SearchCatalogItems.Request.Create.SortOrder {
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

extension SquareContracts1.Catalog.SearchCatalogItems.Request.Create.ProductTypes {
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

extension SquareContracts1.Catalog.SearchCatalogItems.Request.Create.ArchivedState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ARCHIVED_STATE_NOT_ARCHIVED": .archivedStateNotArchived
            case "ARCHIVED_STATE_ARCHIVED": .archivedStateArchived
            case "ARCHIVED_STATE_ALL": .archivedStateAll
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .archivedStateNotArchived: "ARCHIVED_STATE_NOT_ARCHIVED"
        case .archivedStateArchived: "ARCHIVED_STATE_ARCHIVED"
        case .archivedStateAll: "ARCHIVED_STATE_ALL"
        case .other(let value): value
        }
    }
}

extension SquareContracts1.Catalog.SearchCatalogItems.Request.Create {
    public enum StockLevels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case out
        case low
        case other(String)
    }
}

extension SquareContracts1.Catalog.SearchCatalogItems.Request.Create {
    public enum SortOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desc
        case asc
        case other(String)
    }
}

extension SquareContracts1.Catalog.SearchCatalogItems.Request.Create {
    public enum ProductTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension SquareContracts1.Catalog.SearchCatalogItems.Request.Create {
    public enum ArchivedState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archivedStateNotArchived
        case archivedStateArchived
        case archivedStateAll
        case other(String)
    }
}
