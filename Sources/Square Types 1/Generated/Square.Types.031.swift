public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryAdjustment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var referenceId: String?
        public var fromState: Square.InventoryAdjustment.FromState?
        public var toState: Square.InventoryAdjustment.ToState?
        public var fromLocationId: String?
        public var toLocationId: String?
        public var catalogObjectId: String?
        public var catalogObjectType: String?
        public var quantity: String?
        public var totalPriceMoney: Square.Money?
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var source: Square.SourceApplication?
        public var employeeId: String?
        public var teamMemberId: String?
        public var transactionId: String?
        public var refundId: String?
        public var purchaseOrderId: String?
        public var goodsReceiptId: String?
        public var adjustmentGroup: Square.InventoryAdjustmentGroup?
        public var costMoney: Square.Money?
        public var vendorId: String?
        public var physicalCountId: String?
        public var reasonId: Square.InventoryAdjustmentReasonId?

        public init(
            id: String? = nil,
            referenceId: String? = nil,
            fromState: Square.InventoryAdjustment.FromState? = nil,
            toState: Square.InventoryAdjustment.ToState? = nil,
            fromLocationId: String? = nil,
            toLocationId: String? = nil,
            catalogObjectId: String? = nil,
            catalogObjectType: String? = nil,
            quantity: String? = nil,
            totalPriceMoney: Square.Money? = nil,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            source: Square.SourceApplication? = nil,
            employeeId: String? = nil,
            teamMemberId: String? = nil,
            transactionId: String? = nil,
            refundId: String? = nil,
            purchaseOrderId: String? = nil,
            goodsReceiptId: String? = nil,
            adjustmentGroup: Square.InventoryAdjustmentGroup? = nil,
            costMoney: Square.Money? = nil,
            vendorId: String? = nil,
            physicalCountId: String? = nil,
            reasonId: Square.InventoryAdjustmentReasonId? = nil
        ) {
            self.id = id
            self.referenceId = referenceId
            self.fromState = fromState
            self.toState = toState
            self.fromLocationId = fromLocationId
            self.toLocationId = toLocationId
            self.catalogObjectId = catalogObjectId
            self.catalogObjectType = catalogObjectType
            self.quantity = quantity
            self.totalPriceMoney = totalPriceMoney
            self.occurredAt = occurredAt
            self.createdAt = createdAt
            self.source = source
            self.employeeId = employeeId
            self.teamMemberId = teamMemberId
            self.transactionId = transactionId
            self.refundId = refundId
            self.purchaseOrderId = purchaseOrderId
            self.goodsReceiptId = goodsReceiptId
            self.adjustmentGroup = adjustmentGroup
            self.costMoney = costMoney
            self.vendorId = vendorId
            self.physicalCountId = physicalCountId
            self.reasonId = reasonId
        }
    }
}

extension Square.InventoryAdjustment.FromState {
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

extension Square.InventoryAdjustment.ToState {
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

extension Square.InventoryAdjustment {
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

extension Square.InventoryAdjustment {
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
