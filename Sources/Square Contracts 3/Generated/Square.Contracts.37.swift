public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts3.Terminals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refunds: Refunds.Interface, Sendable {
        public protocol Interface {
            var search: SquareContracts3.Terminals.Refunds.Search { get }
            func create(_ request: SquareContracts3.Terminals.Refunds.Request.Create) async throws(Square.Failure) -> Square.CreateTerminalRefundResponse
            func get(terminalRefundId: String) async throws(Square.Failure) -> Square.GetTerminalRefundResponse
            func cancel(terminalRefundId: String) async throws(Square.Failure) -> Square.CancelTerminalRefundResponse
            func dismiss(terminalRefundId: String) async throws(Square.Failure) -> Square.DismissTerminalRefundResponse
        }
    }
}

extension SquareContracts3.Terminals.Refunds: HTTP.Interface {}

extension SquareContracts3.Terminals.Refunds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/terminals/refunds"
        HTTP.Body.json(SquareContracts3.Terminals.Refunds.Request.Create.self)
    }
}

extension SquareContracts3.Terminals.Refunds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/terminals/refunds"
        \.terminalRefundId
    }
}

extension SquareContracts3.Terminals.Refunds.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/terminals/refunds"
        \.terminalRefundId
        "cancel"
    }
}

extension SquareContracts3.Terminals.Refunds.Dismiss: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/terminals/refunds"
        \.terminalRefundId
        "dismiss"
    }
}

extension SquareContracts3.Terminals.Refunds {
    public enum Request {}
}

extension SquareContracts3.Terminals.Refunds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var refund: Square.TerminalRefund?

        public init(idempotencyKey: String, refund: Square.TerminalRefund? = nil) {
            self.idempotencyKey = idempotencyKey
            self.refund = refund
        }
    }
}
