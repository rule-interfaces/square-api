public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferOrderFilter: Hashable, Sendable, JSON.Coded {
        public var sourceLocationIds: [String]?
        public var destinationLocationIds: [String]?
        public var statuses: [Square.TransferOrderFilter.Statuses]?

        public init(sourceLocationIds: [String]? = nil, destinationLocationIds: [String]? = nil, statuses: [Square.TransferOrderFilter.Statuses]? = nil) {
            self.sourceLocationIds = sourceLocationIds
            self.destinationLocationIds = destinationLocationIds
            self.statuses = statuses
        }
    }
}

extension Square.TransferOrderFilter.Statuses {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "STARTED": .started
            case "PARTIALLY_RECEIVED": .partiallyReceived
            case "COMPLETED": .completed
            case "CANCELED": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .started: "STARTED"
        case .partiallyReceived: "PARTIALLY_RECEIVED"
        case .completed: "COMPLETED"
        case .canceled: "CANCELED"
        case .other(let value): value
        }
    }
}

extension Square.TransferOrderFilter {
    public enum Statuses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case started
        case partiallyReceived
        case completed
        case canceled
        case other(String)
    }
}
