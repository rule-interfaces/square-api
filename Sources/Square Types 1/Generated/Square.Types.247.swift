public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchOrdersFulfillmentFilter: Hashable, Sendable, JSON.Coded {
        public var fulfillmentTypes: [Square.SearchOrdersFulfillmentFilter.FulfillmentTypes]?
        public var fulfillmentStates: [Square.SearchOrdersFulfillmentFilter.FulfillmentStates]?

        public init(fulfillmentTypes: [Square.SearchOrdersFulfillmentFilter.FulfillmentTypes]? = nil, fulfillmentStates: [Square.SearchOrdersFulfillmentFilter.FulfillmentStates]? = nil) {
            self.fulfillmentTypes = fulfillmentTypes
            self.fulfillmentStates = fulfillmentStates
        }
    }
}

extension Square.SearchOrdersFulfillmentFilter.FulfillmentTypes {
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

extension Square.SearchOrdersFulfillmentFilter.FulfillmentStates {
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

extension Square.SearchOrdersFulfillmentFilter {
    public enum FulfillmentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pickup
        case shipment
        case delivery
        case inStore
        case other(String)
    }
}

extension Square.SearchOrdersFulfillmentFilter {
    public enum FulfillmentStates: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case proposed
        case reserved
        case prepared
        case completed
        case canceled
        case failed
        case other(String)
    }
}
