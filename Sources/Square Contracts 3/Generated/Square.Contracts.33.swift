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
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var search: SquareContracts3.Terminals.Actions.Search { get }
            func create(_ request: SquareContracts3.Terminals.Actions.Request.Create) async throws(Square.Failure) -> Square.CreateTerminalActionResponse
            func get(actionId: String) async throws(Square.Failure) -> Square.GetTerminalActionResponse
            func cancel(actionId: String) async throws(Square.Failure) -> Square.CancelTerminalActionResponse
            func dismiss(actionId: String) async throws(Square.Failure) -> Square.DismissTerminalActionResponse
        }
    }
}

extension SquareContracts3.Terminals.Actions: HTTP.Interface {}

extension SquareContracts3.Terminals.Actions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/terminals/actions"
        HTTP.Body.json(SquareContracts3.Terminals.Actions.Request.Create.self)
    }
}

extension SquareContracts3.Terminals.Actions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/terminals/actions"
        \.actionId
    }
}

extension SquareContracts3.Terminals.Actions.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/terminals/actions"
        \.actionId
        "cancel"
    }
}

extension SquareContracts3.Terminals.Actions.Dismiss: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/terminals/actions"
        \.actionId
        "dismiss"
    }
}

extension SquareContracts3.Terminals.Actions {
    public enum Request {}
}

extension SquareContracts3.Terminals.Actions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var action: Square.TerminalAction

        @inline(never)
        public init(idempotencyKey: String, action: Square.TerminalAction) {
            self.idempotencyKey = idempotencyKey
            self.action = action
        }
    }
}
