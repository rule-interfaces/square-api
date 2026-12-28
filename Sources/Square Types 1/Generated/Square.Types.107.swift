public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogQueryModifiersForChildList: Hashable, Sendable, JSON.Coded {
        public var childModifierListIds: [String]

        public init(childModifierListIds: [String]) {
            self.childModifierListIds = childModifierListIds
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Range: Hashable, Sendable, JSON.Coded {
        public var min: String?
        public var max: String?

        public init(min: String? = nil, max: String? = nil) {
            self.min = min
            self.max = max
        }
    }
}
