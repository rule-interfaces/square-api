public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Square_Types
public import Square_Types_1

extension SquareContracts1.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enable: Enable.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(Square.Failure) -> Square.EnableEventsResponse
        }
    }
}

extension SquareContracts1.Events.Enable: HTTP.Interface {}

extension SquareContracts1.Events.Enable.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/events/enable"
    }
}
