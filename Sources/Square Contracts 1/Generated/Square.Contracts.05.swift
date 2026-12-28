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
public import Square_Types_2

extension SquareContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            func list(locationId: String, _ query: SquareContracts1.V1.Orders.Request.ListQuery) async throws(Square.Failure) -> [Square.V1Order]
            func get(locationId: String, orderId: String) async throws(Square.Failure) -> Square.V1Order
            func update(locationId: String, orderId: String, _ request: SquareContracts1.V1.Orders.Request.Update) async throws(Square.Failure) -> Square.V1Order
        }
    }
}

extension SquareContracts1.V1.Orders: HTTP.Interface {}

extension SquareContracts1.V1.Orders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1"
        \.locationId
        "orders"
        HTTP.Query.form(SquareContracts1.V1.Orders.Request.ListQuery.self)
    }
}

extension SquareContracts1.V1.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1"
        \.locationId
        "orders"
        \.orderId
    }
}

extension SquareContracts1.V1.Orders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1"
        \.locationId
        "orders"
        \.orderId
        HTTP.Body.json(SquareContracts1.V1.Orders.Request.Update.self)
    }
}

extension SquareContracts1.V1.Orders {
    public enum Request {}
}

extension SquareContracts1.V1.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var order: SquareContracts1.V1.Orders.Request.ListQuery.Order?
        public var limit: Int64?
        public var batchToken: String?

        public init(order: SquareContracts1.V1.Orders.Request.ListQuery.Order? = nil, limit: Int64? = nil, batchToken: String? = nil) {
            self.order = order
            self.limit = limit
            self.batchToken = batchToken
        }
    }
}

extension SquareContracts1.V1.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var action: SquareContracts1.V1.Orders.Request.Update.Action
        public var shippedTrackingNumber: String?
        public var completedNote: String?
        public var refundedNote: String?
        public var canceledNote: String?

        public init(
            action: SquareContracts1.V1.Orders.Request.Update.Action,
            shippedTrackingNumber: String? = nil,
            completedNote: String? = nil,
            refundedNote: String? = nil,
            canceledNote: String? = nil
        ) {
            self.action = action
            self.shippedTrackingNumber = shippedTrackingNumber
            self.completedNote = completedNote
            self.refundedNote = refundedNote
            self.canceledNote = canceledNote
        }
    }
}

extension SquareContracts1.V1.Orders.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension SquareContracts1.V1.Orders.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc = "DESC"
        case asc = "ASC"
    }
}

extension SquareContracts1.V1.Orders.Request.Update.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETE": .complete
            case "CANCEL": .cancel
            case "REFUND": .refund
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "COMPLETE"
        case .cancel: "CANCEL"
        case .refund: "REFUND"
        case .other(let value): value
        }
    }
}

extension SquareContracts1.V1.Orders.Request.Update {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case cancel
        case refund
        case other(String)
    }
}
