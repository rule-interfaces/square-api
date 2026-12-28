public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SquareContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Catalog: Catalog.Interface, Sendable {
        public protocol Interface {
            var batchDelete: SquareContracts1.Catalog.BatchDelete { get }
            var batchRetrieve: SquareContracts1.Catalog.BatchRetrieve { get }
            var batchUpsert: SquareContracts1.Catalog.BatchUpsert { get }
            var images: SquareContracts1.Catalog.Images { get }
            var info: SquareContracts1.Catalog.Info { get }
            var list: SquareContracts1.Catalog.List { get }
            var object: SquareContracts1.Catalog.Object { get }
            var search: SquareContracts1.Catalog.Search { get }
            var searchCatalogItems: SquareContracts1.Catalog.SearchCatalogItems { get }
            var updateItemModifierLists: SquareContracts1.Catalog.UpdateItemModifierLists { get }
            var updateItemTaxes: SquareContracts1.Catalog.UpdateItemTaxes { get }
        }
    }
}

extension SquareContracts1.Catalog: HTTP.Interface {}
