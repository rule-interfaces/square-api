public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Square_Types
public import Square_Types_2

extension SquareContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            var codes: SquareContracts1.Devices.Codes { get }
            func list(_ query: SquareContracts1.Devices.Request.ListQuery) async throws(Square.Failure) -> Square.ListDevicesResponse
            func get(deviceId: String) async throws(Square.Failure) -> Square.GetDeviceResponse
        }
    }
}

extension SquareContracts1.Devices: HTTP.Interface {}

extension SquareContracts1.Devices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/devices"
        HTTP.Query.form(SquareContracts1.Devices.Request.ListQuery.self)
    }
}

extension SquareContracts1.Devices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/devices/codes")
        "v2/devices"
        \.deviceId
    }
}

extension SquareContracts1.Devices {
    public enum Request {}
}

extension SquareContracts1.Devices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var sortOrder: SquareContracts1.Devices.Request.ListQuery.SortOrder?
        public var limit: Int64?
        public var locationId: String?

        public init(cursor: String? = nil, sortOrder: SquareContracts1.Devices.Request.ListQuery.SortOrder? = nil, limit: Int64? = nil, locationId: String? = nil) {
            self.cursor = cursor
            self.sortOrder = sortOrder
            self.limit = limit
            self.locationId = locationId
        }
    }
}

extension SquareContracts1.Devices.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension SquareContracts1.Devices.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc = "DESC"
        case asc = "ASC"
    }
}
