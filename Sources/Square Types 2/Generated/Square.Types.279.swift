public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fulfillment: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var type: Square.Fulfillment.TypeValue?
        public var state: Square.Fulfillment.State?
        public var lineItemApplication: Square.Fulfillment.LineItemApplication?
        public var entries: [Square.FulfillmentFulfillmentEntry]?
        public var metadata: [String: String]?
        public var pickupDetails: Square.FulfillmentPickupDetails?
        public var shipmentDetails: Square.FulfillmentShipmentDetails?
        public var deliveryDetails: Square.FulfillmentDeliveryDetails?
        public var inStoreDetails: Square.FulfillmentInStoreDetails?

        @inline(never)
        public init(
            uid: String? = nil,
            type: Square.Fulfillment.TypeValue? = nil,
            state: Square.Fulfillment.State? = nil,
            lineItemApplication: Square.Fulfillment.LineItemApplication? = nil,
            entries: [Square.FulfillmentFulfillmentEntry]? = nil,
            metadata: [String: String]? = nil,
            pickupDetails: Square.FulfillmentPickupDetails? = nil,
            shipmentDetails: Square.FulfillmentShipmentDetails? = nil,
            deliveryDetails: Square.FulfillmentDeliveryDetails? = nil,
            inStoreDetails: Square.FulfillmentInStoreDetails? = nil
        ) {
            self.uid = uid
            self.type = type
            self.state = state
            self.lineItemApplication = lineItemApplication
            self.entries = entries
            self.metadata = metadata
            self.pickupDetails = pickupDetails
            self.shipmentDetails = shipmentDetails
            self.deliveryDetails = deliveryDetails
            self.inStoreDetails = inStoreDetails
        }
    }
}

extension Square.Fulfillment.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PICKUP": .pickup
            case "SHIPMENT": .shipment
            case "DELIVERY": .delivery
            case "IN_STORE": .inStore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pickup: "PICKUP"
        case .shipment: "SHIPMENT"
        case .delivery: "DELIVERY"
        case .inStore: "IN_STORE"
        case .other(let value): value
        }
    }
}

extension Square.Fulfillment.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROPOSED": .proposed
            case "RESERVED": .reserved
            case "PREPARED": .prepared
            case "COMPLETED": .completed
            case "CANCELED": .canceled
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .proposed: "PROPOSED"
        case .reserved: "RESERVED"
        case .prepared: "PREPARED"
        case .completed: "COMPLETED"
        case .canceled: "CANCELED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Square.Fulfillment.LineItemApplication {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "ENTRY_LIST": .entryList
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .entryList: "ENTRY_LIST"
        case .other(let value): value
        }
    }
}

extension Square.Fulfillment {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pickup
        case shipment
        case delivery
        case inStore
        case other(String)
    }
}

extension Square.Fulfillment {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case proposed
        case reserved
        case prepared
        case completed
        case canceled
        case failed
        case other(String)
    }
}

extension Square.Fulfillment {
    public enum LineItemApplication: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case entryList
        case other(String)
    }
}
