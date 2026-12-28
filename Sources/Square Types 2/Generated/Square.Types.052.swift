public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDevicesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var devices: [Square.Device]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, devices: [Square.Device]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.devices = devices
            self.cursor = cursor
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeviceResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var device: Square.Device?

        public init(errors: [Square.Error]? = nil, device: Square.Device? = nil) {
            self.errors = errors
            self.device = device
        }
    }
}
