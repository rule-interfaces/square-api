public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributeFilter: Hashable, Sendable, JSON.Coded {
        public var customAttributeDefinitionId: String?
        public var key: String?
        public var stringFilter: String?
        public var numberFilter: Square.Range?
        public var selectionUidsFilter: [String]?
        public var boolFilter: Bool?

        public init(
            customAttributeDefinitionId: String? = nil,
            key: String? = nil,
            stringFilter: String? = nil,
            numberFilter: Square.Range? = nil,
            selectionUidsFilter: [String]? = nil,
            boolFilter: Bool? = nil
        ) {
            self.customAttributeDefinitionId = customAttributeDefinitionId
            self.key = key
            self.stringFilter = stringFilter
            self.numberFilter = numberFilter
            self.selectionUidsFilter = selectionUidsFilter
            self.boolFilter = boolFilter
        }
    }
}
