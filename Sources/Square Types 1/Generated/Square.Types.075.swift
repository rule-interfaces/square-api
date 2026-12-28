public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1OrderHistoryEntry: Hashable, Sendable, JSON.Coded {
        public var action: Square.V1OrderHistoryEntry.Action?
        public var createdAt: String?

        public init(action: Square.V1OrderHistoryEntry.Action? = nil, createdAt: String? = nil) {
            self.action = action
            self.createdAt = createdAt
        }
    }
}

extension Square.V1OrderHistoryEntry.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ORDER_PLACED": .orderPlaced
            case "DECLINED": .declined
            case "PAYMENT_RECEIVED": .paymentReceived
            case "CANCELED": .canceled
            case "COMPLETED": .completed
            case "REFUNDED": .refunded
            case "EXPIRED": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .orderPlaced: "ORDER_PLACED"
        case .declined: "DECLINED"
        case .paymentReceived: "PAYMENT_RECEIVED"
        case .canceled: "CANCELED"
        case .completed: "COMPLETED"
        case .refunded: "REFUNDED"
        case .expired: "EXPIRED"
        case .other(let value): value
        }
    }
}

extension Square.V1OrderHistoryEntry {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case orderPlaced
        case declined
        case paymentReceived
        case canceled
        case completed
        case refunded
        case expired
        case other(String)
    }
}
