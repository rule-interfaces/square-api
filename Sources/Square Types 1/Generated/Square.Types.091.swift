public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogTax: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var calculationPhase: Square.CatalogTax.CalculationPhase?
        public var inclusionType: Square.CatalogTax.InclusionType?
        public var percentage: String?
        public var appliesToCustomAmounts: Bool?
        public var enabled: Bool?
        public var appliesToProductSetId: String?

        public init(
            name: String? = nil,
            calculationPhase: Square.CatalogTax.CalculationPhase? = nil,
            inclusionType: Square.CatalogTax.InclusionType? = nil,
            percentage: String? = nil,
            appliesToCustomAmounts: Bool? = nil,
            enabled: Bool? = nil,
            appliesToProductSetId: String? = nil
        ) {
            self.name = name
            self.calculationPhase = calculationPhase
            self.inclusionType = inclusionType
            self.percentage = percentage
            self.appliesToCustomAmounts = appliesToCustomAmounts
            self.enabled = enabled
            self.appliesToProductSetId = appliesToProductSetId
        }
    }
}

extension Square.CatalogTax.CalculationPhase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TAX_SUBTOTAL_PHASE": .taxSubtotalPhase
            case "TAX_TOTAL_PHASE": .taxTotalPhase
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .taxSubtotalPhase: "TAX_SUBTOTAL_PHASE"
        case .taxTotalPhase: "TAX_TOTAL_PHASE"
        case .other(let value): value
        }
    }
}

extension Square.CatalogTax.InclusionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADDITIVE": .additive
            case "INCLUSIVE": .inclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .additive: "ADDITIVE"
        case .inclusive: "INCLUSIVE"
        case .other(let value): value
        }
    }
}

extension Square.CatalogTax {
    public enum CalculationPhase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case taxSubtotalPhase
        case taxTotalPhase
        case other(String)
    }
}

extension Square.CatalogTax {
    public enum InclusionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case additive
        case inclusive
        case other(String)
    }
}
