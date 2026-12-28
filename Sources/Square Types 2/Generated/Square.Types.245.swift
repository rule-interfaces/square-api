public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogModifierList: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var ordinal: Int64?
        public var selectionType: Square.CatalogModifierList.SelectionType?
        public var modifiers: [Square.CatalogObject]?
        public var imageIds: [String]?
        public var allowQuantities: Bool?
        public var isConversational: Bool?
        public var modifierType: Square.CatalogModifierList.ModifierType?
        public var maxLength: Int64?
        public var textRequired: Bool?
        public var internalName: String?
        public var minSelectedModifiers: Int64?
        public var maxSelectedModifiers: Int64?
        public var hiddenFromCustomer: Bool?

        public init(
            name: String? = nil,
            ordinal: Int64? = nil,
            selectionType: Square.CatalogModifierList.SelectionType? = nil,
            modifiers: [Square.CatalogObject]? = nil,
            imageIds: [String]? = nil,
            allowQuantities: Bool? = nil,
            isConversational: Bool? = nil,
            modifierType: Square.CatalogModifierList.ModifierType? = nil,
            maxLength: Int64? = nil,
            textRequired: Bool? = nil,
            internalName: String? = nil,
            minSelectedModifiers: Int64? = nil,
            maxSelectedModifiers: Int64? = nil,
            hiddenFromCustomer: Bool? = nil
        ) {
            self.name = name
            self.ordinal = ordinal
            self.selectionType = selectionType
            self.modifiers = modifiers
            self.imageIds = imageIds
            self.allowQuantities = allowQuantities
            self.isConversational = isConversational
            self.modifierType = modifierType
            self.maxLength = maxLength
            self.textRequired = textRequired
            self.internalName = internalName
            self.minSelectedModifiers = minSelectedModifiers
            self.maxSelectedModifiers = maxSelectedModifiers
            self.hiddenFromCustomer = hiddenFromCustomer
        }
    }
}

extension Square.CatalogModifierList.SelectionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SINGLE": .single
            case "MULTIPLE": .multiple
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .single: "SINGLE"
        case .multiple: "MULTIPLE"
        case .other(let value): value
        }
    }
}

extension Square.CatalogModifierList.ModifierType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LIST": .list
            case "TEXT": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .list: "LIST"
        case .text: "TEXT"
        case .other(let value): value
        }
    }
}

extension Square.CatalogModifierList {
    public enum SelectionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case single
        case multiple
        case other(String)
    }
}

extension Square.CatalogModifierList {
    public enum ModifierType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case list
        case text
        case other(String)
    }
}
