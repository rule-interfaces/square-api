public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogQuickAmount: Hashable, Sendable, JSON.Coded {
        public var type: Square.CatalogQuickAmount.TypeValue
        public var amount: Square.Money
        public var score: Int64?
        public var ordinal: Int64?

        public init(type: Square.CatalogQuickAmount.TypeValue, amount: Square.Money, score: Int64? = nil, ordinal: Int64? = nil) {
            self.type = type
            self.amount = amount
            self.score = score
            self.ordinal = ordinal
        }
    }
}

extension Square.CatalogQuickAmount.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "QUICK_AMOUNT_TYPE_MANUAL": .quickAmountTypeManual
            case "QUICK_AMOUNT_TYPE_AUTO": .quickAmountTypeAuto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .quickAmountTypeManual: "QUICK_AMOUNT_TYPE_MANUAL"
        case .quickAmountTypeAuto: "QUICK_AMOUNT_TYPE_AUTO"
        case .other(let value): value
        }
    }
}

extension Square.CatalogQuickAmount {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case quickAmountTypeManual
        case quickAmountTypeAuto
        case other(String)
    }
}
