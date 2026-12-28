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

extension SquareContracts1.CashDrawers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shifts: Shifts.Interface, Sendable {
        public protocol Interface {
            var events: SquareContracts1.CashDrawers.Shifts.Events { get }
            func list(_ query: SquareContracts1.CashDrawers.Shifts.Request.ListQuery) async throws(Square.Failure) -> Square.ListCashDrawerShiftsResponse
            func get(shiftId: String, _ query: SquareContracts1.CashDrawers.Shifts.Request.GetQuery) async throws(Square.Failure) -> Square.RetrieveCashDrawerShiftResponse
        }
    }
}

extension SquareContracts1.CashDrawers.Shifts: HTTP.Interface {}

extension SquareContracts1.CashDrawers.Shifts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/cash-drawers/shifts"
        HTTP.Query.form(SquareContracts1.CashDrawers.Shifts.Request.ListQuery.self)
    }
}

extension SquareContracts1.CashDrawers.Shifts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/cash-drawers/shifts"
        \.shiftId
        HTTP.Query.form(SquareContracts1.CashDrawers.Shifts.Request.GetQuery.self)
    }
}

extension SquareContracts1.CashDrawers.Shifts {
    public enum Request {}
}

extension SquareContracts1.CashDrawers.Shifts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var locationId: String
        public var sortOrder: SquareContracts1.CashDrawers.Shifts.Request.ListQuery.SortOrder?
        public var beginTime: String?
        public var endTime: String?
        public var limit: Int64?
        public var cursor: String?

        public init(
            locationId: String,
            sortOrder: SquareContracts1.CashDrawers.Shifts.Request.ListQuery.SortOrder? = nil,
            beginTime: String? = nil,
            endTime: String? = nil,
            limit: Int64? = nil,
            cursor: String? = nil
        ) {
            self.locationId = locationId
            self.sortOrder = sortOrder
            self.beginTime = beginTime
            self.endTime = endTime
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension SquareContracts1.CashDrawers.Shifts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var locationId: String

        public init(locationId: String) {
            self.locationId = locationId
        }
    }
}

extension SquareContracts1.CashDrawers.Shifts.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension SquareContracts1.CashDrawers.Shifts.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc = "DESC"
        case asc = "ASC"
    }
}
