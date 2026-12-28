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

extension SquareContracts1.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts1.Customers.Segments.Request.ListQuery) async throws(Square.Failure) -> Square.ListCustomerSegmentsResponse
            func get(segmentId: String) async throws(Square.Failure) -> Square.RetrieveCustomerSegmentResponse
        }
    }
}

extension SquareContracts1.Customers.Segments: HTTP.Interface {}

extension SquareContracts1.Customers.Segments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/customers/segments"
        HTTP.Query.form(SquareContracts1.Customers.Segments.Request.ListQuery.self)
    }
}

extension SquareContracts1.Customers.Segments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/customers/segments"
        \.segmentId
    }
}

extension SquareContracts1.Customers.Segments {
    public enum Request {}
}

extension SquareContracts1.Customers.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var limit: Int64?

        public init(cursor: String? = nil, limit: Int64? = nil) {
            self.cursor = cursor
            self.limit = limit
        }
    }
}
