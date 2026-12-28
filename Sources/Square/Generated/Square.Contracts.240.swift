import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Site {
    public struct Snippet: Sendable {
        package let contract: SquareContracts.API
        package let siteId: String
    }
}

extension Square.Path.Site {
    public var snippet: Square.Path.Site.Snippet { .init(contract: contract, siteId: siteId) }
}

extension Square.Path.Site.Snippet {
    public func get() async throws(Square.Failure) -> Square.RetrieveSnippetResponse { try await self.contract.sites.snippet.get(siteId: self.siteId) }

    public func upsert(snippet: Square.Snippet) async throws(Square.Failure) -> Square.UpsertSnippetResponse {
        try await self.contract.sites.snippet.upsert(siteId: self.siteId, SquareContracts3.Sites.Snippet.Request.Upsert(snippet: snippet))
    }

    public func delete() async throws(Square.Failure) -> Square.DeleteSnippetResponse { try await self.contract.sites.snippet.delete(siteId: self.siteId) }
}
