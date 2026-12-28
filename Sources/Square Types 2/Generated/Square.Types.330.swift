public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderReturnTax: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var sourceTaxUid: String?
        public var catalogObjectId: String?
        public var catalogVersion: Int64?
        public var name: String?
        public var type: Square.OrderReturnTax.TypeValue?
        public var percentage: String?
        public var appliedMoney: Square.Money?
        public var scope: Square.OrderReturnTax.Scope?

        public init(
            uid: String? = nil,
            sourceTaxUid: String? = nil,
            catalogObjectId: String? = nil,
            catalogVersion: Int64? = nil,
            name: String? = nil,
            type: Square.OrderReturnTax.TypeValue? = nil,
            percentage: String? = nil,
            appliedMoney: Square.Money? = nil,
            scope: Square.OrderReturnTax.Scope? = nil
        ) {
            self.uid = uid
            self.sourceTaxUid = sourceTaxUid
            self.catalogObjectId = catalogObjectId
            self.catalogVersion = catalogVersion
            self.name = name
            self.type = type
            self.percentage = percentage
            self.appliedMoney = appliedMoney
            self.scope = scope
        }
    }
}

extension Square.OrderReturnTax.TypeValue {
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

extension Square.OrderReturnTax.Scope {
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

extension Square.OrderReturnTax {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknownTax
        case additive
        case inclusive
        case other(String)
    }
}

extension Square.OrderReturnTax {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case otherTaxScope
        case lineItem
        case order
        case other(String)
    }
}
