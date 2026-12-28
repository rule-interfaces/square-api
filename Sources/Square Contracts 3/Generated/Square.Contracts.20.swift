public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Square_Types
public import Square_Types_2

extension SquareContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sites: Sites.Interface, Sendable {
        public protocol Interface {
            var snippet: SquareContracts3.Sites.Snippet { get }
            func list() async throws(Square.Failure) -> Square.ListSitesResponse
        }
    }
}

extension SquareContracts3.Sites: HTTP.Interface {}

extension SquareContracts3.Sites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sites"
    }
}
