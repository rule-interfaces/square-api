public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogCustomAttributeDefinitionSelectionConfigCustomAttributeSelection: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var uid: String?

        public init(name: String, uid: String? = nil) {
            self.name = name
            self.uid = uid
        }
    }
}
