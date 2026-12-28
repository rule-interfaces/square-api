public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogQueryItemsForModifierList: Hashable, Sendable, JSON.Coded {
        public var modifierListIds: [String]

        public init(modifierListIds: [String]) {
            self.modifierListIds = modifierListIds
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogQueryItemsForItemOptions: Hashable, Sendable, JSON.Coded {
        public var itemOptionIds: [String]?

        public init(itemOptionIds: [String]? = nil) {
            self.itemOptionIds = itemOptionIds
        }
    }
}
