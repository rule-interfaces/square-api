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

extension SquareContracts3.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(subscriptionId: String, _ query: SquareContracts3.Subscriptions.Events.Request.ListQuery) async throws(Square.Failure) -> Square.ListSubscriptionEventsResponse
        }
    }
}

extension SquareContracts3.Subscriptions.Events: HTTP.Interface {}

extension SquareContracts3.Subscriptions.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/subscriptions"
        \.subscriptionId
        "events"
        HTTP.Query.form(SquareContracts3.Subscriptions.Events.Request.ListQuery.self)
    }
}

extension SquareContracts3.Subscriptions.Events {
    public enum Request {}
}

extension SquareContracts3.Subscriptions.Events.Request {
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
