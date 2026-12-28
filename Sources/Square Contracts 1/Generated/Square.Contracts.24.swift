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

extension SquareContracts1.CashDrawers.Shifts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(shiftId: String, _ query: SquareContracts1.CashDrawers.Shifts.Events.Request.ListQuery) async throws(Square.Failure) -> Square.ListCashDrawerShiftEventsResponse
        }
    }
}

extension SquareContracts1.CashDrawers.Shifts.Events: HTTP.Interface {}

extension SquareContracts1.CashDrawers.Shifts.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/cash-drawers/shifts"
        \.shiftId
        "events"
        HTTP.Query.form(SquareContracts1.CashDrawers.Shifts.Events.Request.ListQuery.self)
    }
}

extension SquareContracts1.CashDrawers.Shifts.Events {
    public enum Request {}
}

extension SquareContracts1.CashDrawers.Shifts.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var locationId: String
        public var limit: Int64?
        public var cursor: String?

        public init(locationId: String, limit: Int64? = nil, cursor: String? = nil) {
            self.locationId = locationId
            self.limit = limit
            self.cursor = cursor
        }
    }
}
