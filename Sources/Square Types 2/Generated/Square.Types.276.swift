public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemTax: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var catalogObjectId: String?
        public var catalogVersion: Int64?
        public var name: String?
        public var type: Square.OrderLineItemTax.TypeValue?
        public var percentage: String?
        public var metadata: [String: String]?
        public var appliedMoney: Square.Money?
        public var scope: Square.OrderLineItemTax.Scope?
        public var autoApplied: Bool?

        public init(
            uid: String? = nil,
            catalogObjectId: String? = nil,
            catalogVersion: Int64? = nil,
            name: String? = nil,
            type: Square.OrderLineItemTax.TypeValue? = nil,
            percentage: String? = nil,
            metadata: [String: String]? = nil,
            appliedMoney: Square.Money? = nil,
            scope: Square.OrderLineItemTax.Scope? = nil,
            autoApplied: Bool? = nil
        ) {
            self.uid = uid
            self.catalogObjectId = catalogObjectId
            self.catalogVersion = catalogVersion
            self.name = name
            self.type = type
            self.percentage = percentage
            self.metadata = metadata
            self.appliedMoney = appliedMoney
            self.scope = scope
            self.autoApplied = autoApplied
        }
    }
}

extension Square.OrderLineItemTax.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN_TAX": .unknownTax
            case "ADDITIVE": .additive
            case "INCLUSIVE": .inclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknownTax: "UNKNOWN_TAX"
        case .additive: "ADDITIVE"
        case .inclusive: "INCLUSIVE"
        case .other(let value): value
        }
    }
}

extension Square.OrderLineItemTax.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OTHER_TAX_SCOPE": .otherTaxScope
            case "LINE_ITEM": .lineItem
            case "ORDER": .order
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .otherTaxScope: "OTHER_TAX_SCOPE"
        case .lineItem: "LINE_ITEM"
        case .order: "ORDER"
        case .other(let value): value
        }
    }
}

extension Square.OrderLineItemTax {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknownTax
        case additive
        case inclusive
        case other(String)
    }
}

extension Square.OrderLineItemTax {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case otherTaxScope
        case lineItem
        case order
        case other(String)
    }
}
