public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceStatus: Hashable, Sendable, JSON.Coded {
        public var category: Square.DeviceStatus.Category?

        public init(category: Square.DeviceStatus.Category? = nil) {
            self.category = category
        }
    }
}

extension Square.DeviceStatus.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AVAILABLE": .available
            case "NEEDS_ATTENTION": .needsAttention
            case "OFFLINE": .offline
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "AVAILABLE"
        case .needsAttention: "NEEDS_ATTENTION"
        case .offline: "OFFLINE"
        case .other(let value): value
        }
    }
}

extension Square.DeviceStatus {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case needsAttention
        case offline
        case other(String)
    }
}
