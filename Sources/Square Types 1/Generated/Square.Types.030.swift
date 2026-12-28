public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryAdjustmentReasonId: Hashable, Sendable, JSON.Coded {
        public var type: Square.InventoryAdjustmentReasonId.TypeValue
        public var customReasonId: String?

        public init(type: Square.InventoryAdjustmentReasonId.TypeValue, customReasonId: String? = nil) {
            self.type = type
            self.customReasonId = customReasonId
        }
    }
}

extension Square.InventoryAdjustmentReasonId.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RECEIVED": .received
            case "DAMAGED": .damaged
            case "THEFT": .theft
            case "LOST": .lost
            case "RETURNED": .returned
            case "SPOILAGE_WASTE": .spoilageWaste
            case "SAMPLES_PROMOTIONAL": .samplesPromotional
            case "INTERNAL_USE": .internalUse
            case "VENDOR_RETURN": .vendorReturn
            case "PRODUCTION_WASTE": .productionWaste
            case "SALE": .sale
            case "RECOUNT": .recount
            case "TRANSFER": .transfer
            case "IN_TRANSIT": .inTransit
            case "CANCELED_SALE": .canceledSale
            case "CUSTOM": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .received: "RECEIVED"
        case .damaged: "DAMAGED"
        case .theft: "THEFT"
        case .lost: "LOST"
        case .returned: "RETURNED"
        case .spoilageWaste: "SPOILAGE_WASTE"
        case .samplesPromotional: "SAMPLES_PROMOTIONAL"
        case .internalUse: "INTERNAL_USE"
        case .vendorReturn: "VENDOR_RETURN"
        case .productionWaste: "PRODUCTION_WASTE"
        case .sale: "SALE"
        case .recount: "RECOUNT"
        case .transfer: "TRANSFER"
        case .inTransit: "IN_TRANSIT"
        case .canceledSale: "CANCELED_SALE"
        case .custom: "CUSTOM"
        case .other(let value): value
        }
    }
}

extension Square.InventoryAdjustmentReasonId {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case received
        case damaged
        case theft
        case lost
        case returned
        case spoilageWaste
        case samplesPromotional
        case internalUse
        case vendorReturn
        case productionWaste
        case sale
        case recount
        case transfer
        case inTransit
        case canceledSale
        case custom
        case other(String)
    }
}
