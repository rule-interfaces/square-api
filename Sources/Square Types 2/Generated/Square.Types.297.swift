public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalActionQueryFilter: Hashable, Sendable, JSON.Coded {
        public var deviceId: String?
        public var createdAt: Square.TimeRange?
        public var status: String?
        public var type: Square.TerminalActionQueryFilter.TypeValue?

        public init(deviceId: String? = nil, createdAt: Square.TimeRange? = nil, status: String? = nil, type: Square.TerminalActionQueryFilter.TypeValue? = nil) {
            self.deviceId = deviceId
            self.createdAt = createdAt
            self.status = status
            self.type = type
        }
    }
}

extension Square.TerminalActionQueryFilter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "QR_CODE": .qrCode
            case "PING": .ping
            case "SAVE_CARD": .saveCard
            case "SIGNATURE": .signature
            case "CONFIRMATION": .confirmation
            case "RECEIPT": .receipt
            case "DATA_COLLECTION": .dataCollection
            case "SELECT": .select
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .qrCode: "QR_CODE"
        case .ping: "PING"
        case .saveCard: "SAVE_CARD"
        case .signature: "SIGNATURE"
        case .confirmation: "CONFIRMATION"
        case .receipt: "RECEIPT"
        case .dataCollection: "DATA_COLLECTION"
        case .select: "SELECT"
        case .other(let value): value
        }
    }
}

extension Square.TerminalActionQueryFilter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case qrCode
        case ping
        case saveCard
        case signature
        case confirmation
        case receipt
        case dataCollection
        case select
        case other(String)
    }
}
