public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogCustomAttributeValue: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var stringValue: String?
        public var customAttributeDefinitionId: String?
        public var type: Square.CatalogCustomAttributeValue.TypeValue?
        public var numberValue: String?
        public var booleanValue: Bool?
        public var selectionUidValues: [String]?
        public var key: String?

        public init(
            name: String? = nil,
            stringValue: String? = nil,
            customAttributeDefinitionId: String? = nil,
            type: Square.CatalogCustomAttributeValue.TypeValue? = nil,
            numberValue: String? = nil,
            booleanValue: Bool? = nil,
            selectionUidValues: [String]? = nil,
            key: String? = nil
        ) {
            self.name = name
            self.stringValue = stringValue
            self.customAttributeDefinitionId = customAttributeDefinitionId
            self.type = type
            self.numberValue = numberValue
            self.booleanValue = booleanValue
            self.selectionUidValues = selectionUidValues
            self.key = key
        }
    }
}

extension Square.CatalogCustomAttributeValue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STRING": .string
            case "BOOLEAN": .boolean
            case "NUMBER": .number
            case "SELECTION": .selection
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "STRING"
        case .boolean: "BOOLEAN"
        case .number: "NUMBER"
        case .selection: "SELECTION"
        case .other(let value): value
        }
    }
}

extension Square.CatalogCustomAttributeValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case boolean
        case number
        case selection
        case other(String)
    }
}
