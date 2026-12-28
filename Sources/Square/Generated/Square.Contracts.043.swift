import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Catalog {
    public struct UpdateItemTaxes: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Catalog {
    public var updateItemTaxes: Square.Path.Catalog.UpdateItemTaxes { .init(contract: contract) }
}

extension Square.Path.Catalog.UpdateItemTaxes {
    public func create(itemIds: [String], taxesToEnable: [String]? = nil, taxesToDisable: [String]? = nil) async throws(Square.Failure) -> Square.UpdateItemTaxesResponse {
        try await self.contract.catalog.updateItemTaxes.create(SquareContracts1.Catalog.UpdateItemTaxes.Request.Create(itemIds: itemIds, taxesToEnable: taxesToEnable, taxesToDisable: taxesToDisable))
    }
}
