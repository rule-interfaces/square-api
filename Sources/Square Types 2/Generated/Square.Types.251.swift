public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogQuickAmountsSettings: Hashable, Sendable, JSON.Coded {
        public var option: Square.CatalogQuickAmountsSettings.Option
        public var eligibleForAutoAmounts: Bool?
        public var amounts: [Square.CatalogQuickAmount]?

        public init(option: Square.CatalogQuickAmountsSettings.Option, eligibleForAutoAmounts: Bool? = nil, amounts: [Square.CatalogQuickAmount]? = nil) {
            self.option = option
            self.eligibleForAutoAmounts = eligibleForAutoAmounts
            self.amounts = amounts
        }
    }
}

extension Square.CatalogQuickAmountsSettings.Option {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "MANUAL": .manual
            case "AUTO": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .manual: "MANUAL"
        case .auto: "AUTO"
        case .other(let value): value
        }
    }
}

extension Square.CatalogQuickAmountsSettings {
    public enum Option: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case manual
        case auto
        case other(String)
    }
}
