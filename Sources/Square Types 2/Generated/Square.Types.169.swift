public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveSnippetResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var snippet: Square.Snippet?

        public init(errors: [Square.Error]? = nil, snippet: Square.Snippet? = nil) {
            self.errors = errors
            self.snippet = snippet
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertSnippetResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var snippet: Square.Snippet?

        public init(errors: [Square.Error]? = nil, snippet: Square.Snippet? = nil) {
            self.errors = errors
            self.snippet = snippet
        }
    }
}
