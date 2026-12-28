public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogItemModifierListInfo: Hashable, Sendable, JSON.Coded {
        public var modifierListId: String
        public var modifierOverrides: [Square.CatalogModifierOverride]?
        public var minSelectedModifiers: Int64?
        public var maxSelectedModifiers: Int64?
        public var enabled: Bool?
        public var ordinal: Int64?
        public var allowQuantities: Square.CatalogItemModifierListInfo.AllowQuantities?
        public var isConversational: Square.CatalogItemModifierListInfo.IsConversational?
        public var hiddenFromCustomerOverride: Square.CatalogItemModifierListInfo.HiddenFromCustomerOverride?

        public init(
            modifierListId: String,
            modifierOverrides: [Square.CatalogModifierOverride]? = nil,
            minSelectedModifiers: Int64? = nil,
            maxSelectedModifiers: Int64? = nil,
            enabled: Bool? = nil,
            ordinal: Int64? = nil,
            allowQuantities: Square.CatalogItemModifierListInfo.AllowQuantities? = nil,
            isConversational: Square.CatalogItemModifierListInfo.IsConversational? = nil,
            hiddenFromCustomerOverride: Square.CatalogItemModifierListInfo.HiddenFromCustomerOverride? = nil
        ) {
            self.modifierListId = modifierListId
            self.modifierOverrides = modifierOverrides
            self.minSelectedModifiers = minSelectedModifiers
            self.maxSelectedModifiers = maxSelectedModifiers
            self.enabled = enabled
            self.ordinal = ordinal
            self.allowQuantities = allowQuantities
            self.isConversational = isConversational
            self.hiddenFromCustomerOverride = hiddenFromCustomerOverride
        }
    }
}

extension Square.CatalogItemModifierListInfo.AllowQuantities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO": .no
            case "YES": .yes
            case "NOT_SET": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .no: "NO"
        case .yes: "YES"
        case .notSet: "NOT_SET"
        case .other(let value): value
        }
    }
}

extension Square.CatalogItemModifierListInfo.IsConversational {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO": .no
            case "YES": .yes
            case "NOT_SET": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .no: "NO"
        case .yes: "YES"
        case .notSet: "NOT_SET"
        case .other(let value): value
        }
    }
}

extension Square.CatalogItemModifierListInfo.HiddenFromCustomerOverride {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO": .no
            case "YES": .yes
            case "NOT_SET": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .no: "NO"
        case .yes: "YES"
        case .notSet: "NOT_SET"
        case .other(let value): value
        }
    }
}

extension Square.CatalogItemModifierListInfo {
    public enum AllowQuantities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case no
        case yes
        case notSet
        case other(String)
    }
}

extension Square.CatalogItemModifierListInfo {
    public enum IsConversational: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case no
        case yes
        case notSet
        case other(String)
    }
}

extension Square.CatalogItemModifierListInfo {
    public enum HiddenFromCustomerOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case no
        case yes
        case notSet
        case other(String)
    }
}
