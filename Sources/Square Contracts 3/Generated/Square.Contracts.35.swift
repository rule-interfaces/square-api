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
    public struct Checkouts: Checkouts.Interface, Sendable {
        public protocol Interface {
            var search: SquareContracts3.Terminals.Checkouts.Search { get }
            func create(_ request: SquareContracts3.Terminals.Checkouts.Request.Create) async throws(Square.Failure) -> Square.CreateTerminalCheckoutResponse
            func get(checkoutId: String) async throws(Square.Failure) -> Square.GetTerminalCheckoutResponse
            func cancel(checkoutId: String) async throws(Square.Failure) -> Square.CancelTerminalCheckoutResponse
            func dismiss(checkoutId: String) async throws(Square.Failure) -> Square.DismissTerminalCheckoutResponse
        }
    }
}

extension SquareContracts3.Terminals.Checkouts: HTTP.Interface {}

extension SquareContracts3.Terminals.Checkouts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/terminals/checkouts"
        HTTP.Body.json(SquareContracts3.Terminals.Checkouts.Request.Create.self)
    }
}

extension SquareContracts3.Terminals.Checkouts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/terminals/checkouts"
        \.checkoutId
    }
}

extension SquareContracts3.Terminals.Checkouts.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/terminals/checkouts"
        \.checkoutId
        "cancel"
    }
}

extension SquareContracts3.Terminals.Checkouts.Dismiss: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/terminals/checkouts"
        \.checkoutId
        "dismiss"
    }
}

extension SquareContracts3.Terminals.Checkouts {
    public enum Request {}
}

extension SquareContracts3.Terminals.Checkouts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var checkout: Square.TerminalCheckout

        public init(idempotencyKey: String, checkout: Square.TerminalCheckout) {
            self.idempotencyKey = idempotencyKey
            self.checkout = checkout
        }
    }
}
