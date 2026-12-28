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

extension SquareContracts2.Labor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmployeeWages: EmployeeWages.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts2.Labor.EmployeeWages.Request.ListQuery) async throws(Square.Failure) -> Square.ListEmployeeWagesResponse
            func get(id: String) async throws(Square.Failure) -> Square.GetEmployeeWageResponse
        }
    }
}

extension SquareContracts2.Labor.EmployeeWages: HTTP.Interface {}

extension SquareContracts2.Labor.EmployeeWages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/labor/employee-wages"
        HTTP.Query.form(SquareContracts2.Labor.EmployeeWages.Request.ListQuery.self)
    }
}

extension SquareContracts2.Labor.EmployeeWages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/labor/employee-wages"
        \.id
    }
}

extension SquareContracts2.Labor.EmployeeWages {
    public enum Request {}
}

extension SquareContracts2.Labor.EmployeeWages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var employeeId: String?
        public var limit: Int64?
        public var cursor: String?

        public init(employeeId: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.employeeId = employeeId
            self.limit = limit
            self.cursor = cursor
        }
    }
}
