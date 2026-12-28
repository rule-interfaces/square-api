public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Square_Types
public import Square_Types_2

extension SquareContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payouts: Payouts.Interface, Sendable {
        public protocol Interface {
            var payoutEntries: SquareContracts3.Payouts.PayoutEntries { get }
            func list(_ query: SquareContracts3.Payouts.Request.ListQuery) async throws(Square.Failure) -> Square.ListPayoutsResponse
            func get(payoutId: String) async throws(Square.Failure) -> Square.GetPayoutResponse
        }
    }
}

extension SquareContracts3.Payouts: HTTP.Interface {}

extension SquareContracts3.Payouts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/payouts"
        HTTP.Query.form(SquareContracts3.Payouts.Request.ListQuery.self)
    }
}

extension SquareContracts3.Payouts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/payouts"
        \.payoutId
    }
}

extension SquareContracts3.Payouts {
    public enum Request {}
}

extension SquareContracts3.Payouts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var locationId: String?
        public var status: SquareContracts3.Payouts.Request.ListQuery.Status?
        public var beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sortOrder: SquareContracts3.Payouts.Request.ListQuery.SortOrder?
        public var cursor: String?
        public var limit: Int64?

        public init(
            locationId: String? = nil,
            status: SquareContracts3.Payouts.Request.ListQuery.Status? = nil,
            beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortOrder: SquareContracts3.Payouts.Request.ListQuery.SortOrder? = nil,
            cursor: String? = nil,
            limit: Int64? = nil
        ) {
            self.locationId = locationId
            self.status = status
            self.beginTime = beginTime
            self.endTime = endTime
            self.sortOrder = sortOrder
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension SquareContracts3.Payouts.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension SquareContracts3.Payouts.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension SquareContracts3.Payouts.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sent = "SENT"
        case failed = "FAILED"
        case paid = "PAID"
    }
}

extension SquareContracts3.Payouts.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc = "DESC"
        case asc = "ASC"
    }
}
