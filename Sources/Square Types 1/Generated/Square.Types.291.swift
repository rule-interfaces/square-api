public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogModifierOverride: Hashable, Sendable, JSON.Coded {
        public var modifierId: String
        public var onByDefault: Bool?
        public var hiddenOnlineOverride: Square.CatalogModifierOverride.HiddenOnlineOverride?
        public var onByDefaultOverride: Square.CatalogModifierOverride.OnByDefaultOverride?

        public init(
            modifierId: String,
            onByDefault: Bool? = nil,
            hiddenOnlineOverride: Square.CatalogModifierOverride.HiddenOnlineOverride? = nil,
            onByDefaultOverride: Square.CatalogModifierOverride.OnByDefaultOverride? = nil
        ) {
            self.modifierId = modifierId
            self.onByDefault = onByDefault
            self.hiddenOnlineOverride = hiddenOnlineOverride
            self.onByDefaultOverride = onByDefaultOverride
        }
    }
}

extension Square.CatalogModifierOverride.HiddenOnlineOverride {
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

extension Square.CatalogModifierOverride.OnByDefaultOverride {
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

extension Square.CatalogModifierOverride {
    public enum HiddenOnlineOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case no
        case yes
        case notSet
        case other(String)
    }
}

extension Square.CatalogModifierOverride {
    public enum OnByDefaultOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case no
        case yes
        case notSet
        case other(String)
    }
}
