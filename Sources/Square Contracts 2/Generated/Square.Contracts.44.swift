public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension SquareContracts2.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            func list(locationId: String, _ query: SquareContracts2.Locations.Transactions.Request.ListQuery) async throws(Square.Failure) -> Square.ListTransactionsResponse
            func get(locationId: String, transactionId: String) async throws(Square.Failure) -> Square.RetrieveTransactionResponse
        }
    }
}

extension SquareContracts2.Locations.Transactions: HTTP.Interface {}

extension SquareContracts2.Locations.Transactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/locations/custom-attribute-definitions/{}")
        "v2/locations"
        \.locationId
        "transactions"
        HTTP.Query.form(SquareContracts2.Locations.Transactions.Request.ListQuery.self)
    }
}

extension SquareContracts2.Locations.Transactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/locations"
        \.locationId
        "transactions"
        \.transactionId
    }
}

extension SquareContracts2.Locations.Transactions {
    public enum Request {}
}

extension SquareContracts2.Locations.Transactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sortOrder: SquareContracts2.Locations.Transactions.Request.ListQuery.SortOrder?
        public var cursor: String?

        public init(
            beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortOrder: SquareContracts2.Locations.Transactions.Request.ListQuery.SortOrder? = nil,
            cursor: String? = nil
        ) {
            self.beginTime = beginTime
            self.endTime = endTime
            self.sortOrder = sortOrder
            self.cursor = cursor
        }
    }
}

extension SquareContracts2.Locations.Transactions.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension SquareContracts2.Locations.Transactions.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc = "DESC"
        case asc = "ASC"
    }
}
