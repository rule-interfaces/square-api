public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Square_Types
public import Square_Types_2

extension SquareContracts1.Oauth2.Token {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Square.Failure) -> Square.RetrieveTokenStatusResponse
        }
    }
}

extension SquareContracts1.Oauth2.Token.Status: HTTP.Interface {}

extension SquareContracts1.Oauth2.Token.Status.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth2/token/status"
    }
}
