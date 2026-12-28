public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalCheckoutQueryFilter: Hashable, Sendable, JSON.Coded {
        public var deviceId: String?
        public var createdAt: Square.TimeRange?
        public var status: String?

        public init(deviceId: String? = nil, createdAt: Square.TimeRange? = nil, status: String? = nil) {
            self.deviceId = deviceId
            self.createdAt = createdAt
            self.status = status
        }
    }
}
