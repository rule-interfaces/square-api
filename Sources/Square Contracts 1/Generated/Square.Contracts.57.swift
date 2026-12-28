public import Form
public import Form_Macros
public import HTTP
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
    public struct Employees: Employees.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts1.Employees.Request.ListQuery) async throws(Square.Failure) -> Square.ListEmployeesResponse
            func get(id: String) async throws(Square.Failure) -> Square.RetrieveEmployeeResponse
        }
    }
}

extension SquareContracts1.Employees: HTTP.Interface {}

extension SquareContracts1.Employees.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/employees"
        HTTP.Query.form(SquareContracts1.Employees.Request.ListQuery.self)
    }
}

extension SquareContracts1.Employees.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/employees"
        \.id
    }
}

extension SquareContracts1.Employees {
    public enum Request {}
}

extension SquareContracts1.Employees.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var locationId: String?
        public var status: SquareContracts1.Employees.Request.ListQuery.Status?
        public var limit: Int64?
        public var cursor: String?

        public init(locationId: String? = nil, status: SquareContracts1.Employees.Request.ListQuery.Status? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.locationId = locationId
            self.status = status
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension SquareContracts1.Employees.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension SquareContracts1.Employees.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active = "ACTIVE"
        case inactive = "INACTIVE"
    }
}
