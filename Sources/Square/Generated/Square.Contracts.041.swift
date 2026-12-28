public import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Catalog {
    public struct SearchCatalogItems: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Catalog {
    public var searchCatalogItems: Square.Path.Catalog.SearchCatalogItems { .init(contract: contract) }
}

extension Square.Path.Catalog.SearchCatalogItems {
    public func create(
        textFilter: String? = nil,
        categoryIds: [String]? = nil,
        stockLevels: [SquareContracts1.Catalog.SearchCatalogItems.Request.Create.StockLevels]? = nil,
        enabledLocationIds: [String]? = nil,
        cursor: String? = nil,
        limit: Int64? = nil,
        sortOrder: SquareContracts1.Catalog.SearchCatalogItems.Request.Create.SortOrder? = nil,
        productTypes: [SquareContracts1.Catalog.SearchCatalogItems.Request.Create.ProductTypes]? = nil,
        customAttributeFilters: [Square.CustomAttributeFilter]? = nil,
        archivedState: SquareContracts1.Catalog.SearchCatalogItems.Request.Create.ArchivedState? = nil,
        includeOptions: Square.IncludeOptions? = nil
    ) async throws(Square.Failure) -> Square.SearchCatalogItemsResponse {
        try await self.contract.catalog.searchCatalogItems.create(
            SquareContracts1.Catalog.SearchCatalogItems.Request.Create(
                textFilter: textFilter,
                categoryIds: categoryIds,
                stockLevels: stockLevels,
                enabledLocationIds: enabledLocationIds,
                cursor: cursor,
                limit: limit,
                sortOrder: sortOrder,
                productTypes: productTypes,
                customAttributeFilters: customAttributeFilters,
                archivedState: archivedState,
                includeOptions: includeOptions
            )
        )
    }
}
