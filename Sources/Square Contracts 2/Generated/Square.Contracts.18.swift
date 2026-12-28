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

extension SquareContracts2.Inventory.Changes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BatchRetrieve: BatchRetrieve.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts2.Inventory.Changes.BatchRetrieve.Request.Create) async throws(Square.Failure) -> Square.BatchRetrieveInventoryChangesResponse
        }
    }
}

extension SquareContracts2.Inventory.Changes.BatchRetrieve: HTTP.Interface {}

extension SquareContracts2.Inventory.Changes.BatchRetrieve.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/inventory/changes/batch-retrieve"
        HTTP.Body.json(SquareContracts2.Inventory.Changes.BatchRetrieve.Request.Create.self)
    }
}

extension SquareContracts2.Inventory.Changes.BatchRetrieve {
    public enum Request {}
}

extension SquareContracts2.Inventory.Changes.BatchRetrieve.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var catalogObjectIds: [String]?
        public var locationIds: [String]?
        public var types: [SquareContracts2.Inventory.Changes.BatchRetrieve.Request.Create.Types]?
        public var states: [SquareContracts2.Inventory.Changes.BatchRetrieve.Request.Create.States]?
        public var updatedAfter: String?
        public var updatedBefore: String?
        public var cursor: String?
        public var limit: Int64?
        public var sort: Square.BatchRetrieveInventoryChangesSort?
        public var reasonIds: [Square.InventoryAdjustmentReasonId]?

        public init(
            catalogObjectIds: [String]? = nil,
            locationIds: [String]? = nil,
            types: [SquareContracts2.Inventory.Changes.BatchRetrieve.Request.Create.Types]? = nil,
            states: [SquareContracts2.Inventory.Changes.BatchRetrieve.Request.Create.States]? = nil,
            updatedAfter: String? = nil,
            updatedBefore: String? = nil,
            cursor: String? = nil,
            limit: Int64? = nil,
            sort: Square.BatchRetrieveInventoryChangesSort? = nil,
            reasonIds: [Square.InventoryAdjustmentReasonId]? = nil
        ) {
            self.catalogObjectIds = catalogObjectIds
            self.locationIds = locationIds
            self.types = types
            self.states = states
            self.updatedAfter = updatedAfter
            self.updatedBefore = updatedBefore
            self.cursor = cursor
            self.limit = limit
            self.sort = sort
            self.reasonIds = reasonIds
        }
    }
}

extension SquareContracts2.Inventory.Changes.BatchRetrieve.Request.Create.Types {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PHYSICAL_COUNT": .physicalCount
            case "ADJUSTMENT": .adjustment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .physicalCount: "PHYSICAL_COUNT"
        case .adjustment: "ADJUSTMENT"
        case .other(let value): value
        }
    }
}

extension SquareContracts2.Inventory.Changes.BatchRetrieve.Request.Create.States {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM": .custom
            case "IN_STOCK": .inStock
            case "SOLD": .sold
            case "RETURNED_BY_CUSTOMER": .returnedByCustomer
            case "RESERVED_FOR_SALE": .reservedForSale
            case "SOLD_ONLINE": .soldOnline
            case "ORDERED_FROM_VENDOR": .orderedFromVendor
            case "RECEIVED_FROM_VENDOR": .receivedFromVendor
            case "IN_TRANSIT_TO": .inTransitTo
            case "NONE": .none
            case "WASTE": .waste
            case "UNLINKED_RETURN": .unlinkedReturn
            case "COMPOSED": .composed
            case "DECOMPOSED": .decomposed
            case "SUPPORTED_BY_NEWER_VERSION": .supportedByNewerVersion
            case "IN_TRANSIT": .inTransit
            case "UNTRACKED": .untracked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "CUSTOM"
        case .inStock: "IN_STOCK"
        case .sold: "SOLD"
        case .returnedByCustomer: "RETURNED_BY_CUSTOMER"
        case .reservedForSale: "RESERVED_FOR_SALE"
        case .soldOnline: "SOLD_ONLINE"
        case .orderedFromVendor: "ORDERED_FROM_VENDOR"
        case .receivedFromVendor: "RECEIVED_FROM_VENDOR"
        case .inTransitTo: "IN_TRANSIT_TO"
        case .none: "NONE"
        case .waste: "WASTE"
        case .unlinkedReturn: "UNLINKED_RETURN"
        case .composed: "COMPOSED"
        case .decomposed: "DECOMPOSED"
        case .supportedByNewerVersion: "SUPPORTED_BY_NEWER_VERSION"
        case .inTransit: "IN_TRANSIT"
        case .untracked: "UNTRACKED"
        case .other(let value): value
        }
    }
}

extension SquareContracts2.Inventory.Changes.BatchRetrieve.Request.Create {
    public enum Types: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case physicalCount
        case adjustment
        case other(String)
    }
}

extension SquareContracts2.Inventory.Changes.BatchRetrieve.Request.Create {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case inStock
        case sold
        case returnedByCustomer
        case reservedForSale
        case soldOnline
        case orderedFromVendor
        case receivedFromVendor
        case inTransitTo
        case none
        case waste
        case unlinkedReturn
        case composed
        case decomposed
        case supportedByNewerVersion
        case inTransit
        case untracked
        case other(String)
    }
}
