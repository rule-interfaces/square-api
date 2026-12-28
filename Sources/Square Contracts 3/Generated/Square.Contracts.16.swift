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

extension SquareContracts3.Payouts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PayoutEntries: PayoutEntries.Interface, Sendable {
        public protocol Interface {
            func list(payoutId: String, _ query: SquareContracts3.Payouts.PayoutEntries.Request.ListQuery) async throws(Square.Failure) -> Square.ListPayoutEntriesResponse
        }
    }
}

extension SquareContracts3.Payouts.PayoutEntries: HTTP.Interface {}

extension SquareContracts3.Payouts.PayoutEntries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/payouts"
        \.payoutId
        "payout-entries"
        HTTP.Query.form(SquareContracts3.Payouts.PayoutEntries.Request.ListQuery.self)
    }
}

extension SquareContracts3.Payouts.PayoutEntries {
    public enum Request {}
}

extension SquareContracts3.Payouts.PayoutEntries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var sortOrder: SquareContracts3.Payouts.PayoutEntries.Request.ListQuery.SortOrder?
        public var cursor: String?
        public var limit: Int64?

        public init(sortOrder: SquareContracts3.Payouts.PayoutEntries.Request.ListQuery.SortOrder? = nil, cursor: String? = nil, limit: Int64? = nil) {
            self.sortOrder = sortOrder
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension SquareContracts3.Payouts.PayoutEntries.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension SquareContracts3.Payouts.PayoutEntries.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc = "DESC"
        case asc = "ASC"
    }
}
