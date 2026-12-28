public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts1.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Codes: Codes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts1.Devices.Codes.Request.ListQuery) async throws(Square.Failure) -> Square.ListDeviceCodesResponse
            func create(_ request: SquareContracts1.Devices.Codes.Request.Create) async throws(Square.Failure) -> Square.CreateDeviceCodeResponse
            func get(id: String) async throws(Square.Failure) -> Square.GetDeviceCodeResponse
        }
    }
}

extension SquareContracts1.Devices.Codes: HTTP.Interface {}

extension SquareContracts1.Devices.Codes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/devices/codes"
        HTTP.Query.form(SquareContracts1.Devices.Codes.Request.ListQuery.self)
    }
}

extension SquareContracts1.Devices.Codes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/devices/codes"
        HTTP.Body.json(SquareContracts1.Devices.Codes.Request.Create.self)
    }
}

extension SquareContracts1.Devices.Codes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/devices/codes"
        \.id
    }
}

extension SquareContracts1.Devices.Codes {
    public enum Request {}
}

extension SquareContracts1.Devices.Codes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var locationId: String?
        public var productType: String?
        public var status: SquareContracts1.Devices.Codes.Request.ListQuery.Status?

        public init(cursor: String? = nil, locationId: String? = nil, productType: String? = nil, status: SquareContracts1.Devices.Codes.Request.ListQuery.Status? = nil) {
            self.cursor = cursor
            self.locationId = locationId
            self.productType = productType
            self.status = status
        }
    }
}

extension SquareContracts1.Devices.Codes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var deviceCode: Square.DeviceCode

        public init(idempotencyKey: String, deviceCode: Square.DeviceCode) {
            self.idempotencyKey = idempotencyKey
            self.deviceCode = deviceCode
        }
    }
}

extension SquareContracts1.Devices.Codes.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension SquareContracts1.Devices.Codes.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unknown = "UNKNOWN"
        case unpaired = "UNPAIRED"
        case paired = "PAIRED"
        case expired = "EXPIRED"
    }
}
