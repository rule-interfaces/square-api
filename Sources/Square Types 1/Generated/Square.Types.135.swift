public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryAdjustmentGroup: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var rootAdjustmentId: String?
        public var fromState: Square.InventoryAdjustmentGroup.FromState?
        public var toState: Square.InventoryAdjustmentGroup.ToState?

        public init(id: String? = nil, rootAdjustmentId: String? = nil, fromState: Square.InventoryAdjustmentGroup.FromState? = nil, toState: Square.InventoryAdjustmentGroup.ToState? = nil) {
            self.id = id
            self.rootAdjustmentId = rootAdjustmentId
            self.fromState = fromState
            self.toState = toState
        }
    }
}

extension Square.InventoryAdjustmentGroup.FromState {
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

extension Square.InventoryAdjustmentGroup.ToState {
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

extension Square.InventoryAdjustmentGroup {
    public enum FromState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Square.InventoryAdjustmentGroup {
    public enum ToState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
