public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Square_Types
public import Square_Types_2

extension SquareContracts3.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            func delete(subscriptionId: String, actionId: String) async throws(Square.Failure) -> Square.DeleteSubscriptionActionResponse
        }
    }
}

extension SquareContracts3.Subscriptions.Actions: HTTP.Interface {}

extension SquareContracts3.Subscriptions.Actions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/subscriptions"
        \.subscriptionId
        "actions"
        \.actionId
    }
}
