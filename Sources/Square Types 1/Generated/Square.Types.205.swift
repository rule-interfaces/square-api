public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CategoryPathToRootNode: Hashable, Sendable, JSON.Coded {
        public var categoryId: String?
        public var categoryName: String?

        public init(categoryId: String? = nil, categoryName: String? = nil) {
            self.categoryId = categoryId
            self.categoryName = categoryName
        }
    }
}
