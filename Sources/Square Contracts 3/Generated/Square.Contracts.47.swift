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

extension SquareContracts3.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventTypes: EventTypes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts3.Webhooks.EventTypes.Request.ListQuery) async throws(Square.Failure) -> Square.ListWebhookEventTypesResponse
        }
    }
}

extension SquareContracts3.Webhooks.EventTypes: HTTP.Interface {}

extension SquareContracts3.Webhooks.EventTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/webhooks/event-types"
        HTTP.Query.form(SquareContracts3.Webhooks.EventTypes.Request.ListQuery.self)
    }
}

extension SquareContracts3.Webhooks.EventTypes {
    public enum Request {}
}

extension SquareContracts3.Webhooks.EventTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var apiVersion: String?

        public init(apiVersion: String? = nil) {
            self.apiVersion = apiVersion
        }
    }
}
