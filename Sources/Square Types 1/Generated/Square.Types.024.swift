public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDeviceCodeResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var deviceCode: Square.DeviceCode?

        public init(errors: [Square.Error]? = nil, deviceCode: Square.DeviceCode? = nil) {
            self.errors = errors
            self.deviceCode = deviceCode
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeviceCodeResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var deviceCode: Square.DeviceCode?

        public init(errors: [Square.Error]? = nil, deviceCode: Square.DeviceCode? = nil) {
            self.errors = errors
            self.deviceCode = deviceCode
        }
    }
}
