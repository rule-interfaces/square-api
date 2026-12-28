public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryCount: Hashable, Sendable, JSON.Coded {
        public var catalogObjectId: String?
        public var catalogObjectType: String?
        public var state: Square.InventoryCount.State?
        public var locationId: String?
        public var quantity: String?
        public var calculatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isEstimated: Bool?

        public init(
            catalogObjectId: String? = nil,
            catalogObjectType: String? = nil,
            state: Square.InventoryCount.State? = nil,
            locationId: String? = nil,
            quantity: String? = nil,
            calculatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isEstimated: Bool? = nil
        ) {
            self.catalogObjectId = catalogObjectId
            self.catalogObjectType = catalogObjectType
            self.state = state
            self.locationId = locationId
            self.quantity = quantity
            self.calculatedAt = calculatedAt
            self.isEstimated = isEstimated
        }
    }
}

extension Square.InventoryCount.State {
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

extension Square.InventoryCount {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
