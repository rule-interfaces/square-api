public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCustomerResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var customer: Square.Customer?

        public init(errors: [Square.Error]? = nil, customer: Square.Customer? = nil) {
            self.errors = errors
            self.customer = customer
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDeviceCodesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var deviceCodes: [Square.DeviceCode]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, deviceCodes: [Square.DeviceCode]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.deviceCodes = deviceCodes
            self.cursor = cursor
        }
    }
}
