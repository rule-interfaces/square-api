public import Coder
public import IETF_RFC_3339
public import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Catalog {
    public struct Search: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Catalog {
    public var search: Square.Path.Catalog.Search { .init(contract: contract) }
}

extension Square.Path.Catalog.Search {
    public func create(
        cursor: String? = nil,
        objectTypes: [SquareContracts1.Catalog.Search.Request.Create.ObjectTypes]? = nil,
        includeDeletedObjects: Bool? = nil,
        includeRelatedObjects: Bool? = nil,
        beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        query: Square.CatalogQuery? = nil,
        limit: Int64? = nil,
        includeCategoryPathToRoot: Bool? = nil,
        includeOptions: Square.IncludeOptions? = nil
    ) async throws(Square.Failure) -> Square.SearchCatalogObjectsResponse {
        try await self.contract.catalog.search.create(
            SquareContracts1.Catalog.Search.Request.Create(
                cursor: cursor,
                objectTypes: objectTypes,
                includeDeletedObjects: includeDeletedObjects,
                includeRelatedObjects: includeRelatedObjects,
                beginTime: beginTime,
                query: query,
                limit: limit,
                includeCategoryPathToRoot: includeCategoryPathToRoot,
                includeOptions: includeOptions
            )
        )
    }
}
