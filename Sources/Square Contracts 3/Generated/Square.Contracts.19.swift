public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts3.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snippet: Snippet.Interface, Sendable {
        public protocol Interface {
            func get(siteId: String) async throws(Square.Failure) -> Square.RetrieveSnippetResponse
            func upsert(siteId: String, _ request: SquareContracts3.Sites.Snippet.Request.Upsert) async throws(Square.Failure) -> Square.UpsertSnippetResponse
            func delete(siteId: String) async throws(Square.Failure) -> Square.DeleteSnippetResponse
        }
    }
}

extension SquareContracts3.Sites.Snippet: HTTP.Interface {}

extension SquareContracts3.Sites.Snippet.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sites"
        \.siteId
        "snippet"
    }
}

extension SquareContracts3.Sites.Snippet.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sites"
        \.siteId
        "snippet"
        HTTP.Body.json(SquareContracts3.Sites.Snippet.Request.Upsert.self)
    }
}

extension SquareContracts3.Sites.Snippet.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/sites"
        \.siteId
        "snippet"
    }
}

extension SquareContracts3.Sites.Snippet {
    public enum Request {}
}

extension SquareContracts3.Sites.Snippet.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var snippet: Square.Snippet

        public init(snippet: Square.Snippet) {
            self.snippet = snippet
        }
    }
}
