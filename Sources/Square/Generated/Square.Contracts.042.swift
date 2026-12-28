import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Catalog {
    public struct UpdateItemModifierLists: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Catalog {
    public var updateItemModifierLists: Square.Path.Catalog.UpdateItemModifierLists { .init(contract: contract) }
}

extension Square.Path.Catalog.UpdateItemModifierLists {
    public func create(itemIds: [String], modifierListsToEnable: [String]? = nil, modifierListsToDisable: [String]? = nil) async throws(Square.Failure) -> Square.UpdateItemModifierListsResponse {
        try await self.contract.catalog.updateItemModifierLists.create(
            SquareContracts1.Catalog.UpdateItemModifierLists.Request.Create(itemIds: itemIds, modifierListsToEnable: modifierListsToEnable, modifierListsToDisable: modifierListsToDisable)
        )
    }
}
