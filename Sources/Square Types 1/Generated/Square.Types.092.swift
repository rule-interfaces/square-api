public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogDiscount: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var discountType: Square.CatalogDiscount.DiscountType?
        public var percentage: String?
        public var amountMoney: Square.Money?
        public var pinRequired: Bool?
        public var labelColor: String?
        public var modifyTaxBasis: Square.CatalogDiscount.ModifyTaxBasis?
        public var maximumAmountMoney: Square.Money?

        public init(
            name: String? = nil,
            discountType: Square.CatalogDiscount.DiscountType? = nil,
            percentage: String? = nil,
            amountMoney: Square.Money? = nil,
            pinRequired: Bool? = nil,
            labelColor: String? = nil,
            modifyTaxBasis: Square.CatalogDiscount.ModifyTaxBasis? = nil,
            maximumAmountMoney: Square.Money? = nil
        ) {
            self.name = name
            self.discountType = discountType
            self.percentage = percentage
            self.amountMoney = amountMoney
            self.pinRequired = pinRequired
            self.labelColor = labelColor
            self.modifyTaxBasis = modifyTaxBasis
            self.maximumAmountMoney = maximumAmountMoney
        }
    }
}

extension Square.CatalogDiscount.DiscountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIXED_PERCENTAGE": .fixedPercentage
            case "FIXED_AMOUNT": .fixedAmount
            case "VARIABLE_PERCENTAGE": .variablePercentage
            case "VARIABLE_AMOUNT": .variableAmount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedPercentage: "FIXED_PERCENTAGE"
        case .fixedAmount: "FIXED_AMOUNT"
        case .variablePercentage: "VARIABLE_PERCENTAGE"
        case .variableAmount: "VARIABLE_AMOUNT"
        case .other(let value): value
        }
    }
}

extension Square.CatalogDiscount.ModifyTaxBasis {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MODIFY_TAX_BASIS": .modifyTaxBasis
            case "DO_NOT_MODIFY_TAX_BASIS": .doNotModifyTaxBasis
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modifyTaxBasis: "MODIFY_TAX_BASIS"
        case .doNotModifyTaxBasis: "DO_NOT_MODIFY_TAX_BASIS"
        case .other(let value): value
        }
    }
}

extension Square.CatalogDiscount {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedPercentage
        case fixedAmount
        case variablePercentage
        case variableAmount
        case other(String)
    }
}

extension Square.CatalogDiscount {
    public enum ModifyTaxBasis: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modifyTaxBasis
        case doNotModifyTaxBasis
        case other(String)
    }
}
