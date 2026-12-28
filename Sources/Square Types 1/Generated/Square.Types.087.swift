public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogInfoResponseLimits: Hashable, Sendable, JSON.Coded {
        public var batchUpsertMaxObjectsPerBatch: Int64?
        public var batchUpsertMaxTotalObjects: Int64?
        public var batchRetrieveMaxObjectIds: Int64?
        public var searchMaxPageLimit: Int64?
        public var batchDeleteMaxObjectIds: Int64?
        public var updateItemTaxesMaxItemIds: Int64?
        public var updateItemTaxesMaxTaxesToEnable: Int64?
        public var updateItemTaxesMaxTaxesToDisable: Int64?
        public var updateItemModifierListsMaxItemIds: Int64?
        public var updateItemModifierListsMaxModifierListsToEnable: Int64?
        public var updateItemModifierListsMaxModifierListsToDisable: Int64?

        public init(
            batchUpsertMaxObjectsPerBatch: Int64? = nil,
            batchUpsertMaxTotalObjects: Int64? = nil,
            batchRetrieveMaxObjectIds: Int64? = nil,
            searchMaxPageLimit: Int64? = nil,
            batchDeleteMaxObjectIds: Int64? = nil,
            updateItemTaxesMaxItemIds: Int64? = nil,
            updateItemTaxesMaxTaxesToEnable: Int64? = nil,
            updateItemTaxesMaxTaxesToDisable: Int64? = nil,
            updateItemModifierListsMaxItemIds: Int64? = nil,
            updateItemModifierListsMaxModifierListsToEnable: Int64? = nil,
            updateItemModifierListsMaxModifierListsToDisable: Int64? = nil
        ) {
            self.batchUpsertMaxObjectsPerBatch = batchUpsertMaxObjectsPerBatch
            self.batchUpsertMaxTotalObjects = batchUpsertMaxTotalObjects
            self.batchRetrieveMaxObjectIds = batchRetrieveMaxObjectIds
            self.searchMaxPageLimit = searchMaxPageLimit
            self.batchDeleteMaxObjectIds = batchDeleteMaxObjectIds
            self.updateItemTaxesMaxItemIds = updateItemTaxesMaxItemIds
            self.updateItemTaxesMaxTaxesToEnable = updateItemTaxesMaxTaxesToEnable
            self.updateItemTaxesMaxTaxesToDisable = updateItemTaxesMaxTaxesToDisable
            self.updateItemModifierListsMaxItemIds = updateItemModifierListsMaxItemIds
            self.updateItemModifierListsMaxModifierListsToEnable = updateItemModifierListsMaxModifierListsToEnable
            self.updateItemModifierListsMaxModifierListsToDisable = updateItemModifierListsMaxModifierListsToDisable
        }
    }
}
