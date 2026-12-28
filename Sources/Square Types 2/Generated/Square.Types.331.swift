public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderReturnDiscount: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var sourceDiscountUid: String?
        public var catalogObjectId: String?
        public var catalogVersion: Int64?
        public var name: String?
        public var type: Square.OrderReturnDiscount.TypeValue?
        public var percentage: String?
        public var amountMoney: Square.Money?
        public var appliedMoney: Square.Money?
        public var scope: Square.OrderReturnDiscount.Scope?

        public init(
            uid: String? = nil,
            sourceDiscountUid: String? = nil,
            catalogObjectId: String? = nil,
            catalogVersion: Int64? = nil,
            name: String? = nil,
            type: Square.OrderReturnDiscount.TypeValue? = nil,
            percentage: String? = nil,
            amountMoney: Square.Money? = nil,
            appliedMoney: Square.Money? = nil,
            scope: Square.OrderReturnDiscount.Scope? = nil
        ) {
            self.uid = uid
            self.sourceDiscountUid = sourceDiscountUid
            self.catalogObjectId = catalogObjectId
            self.catalogVersion = catalogVersion
            self.name = name
            self.type = type
            self.percentage = percentage
            self.amountMoney = amountMoney
            self.appliedMoney = appliedMoney
            self.scope = scope
        }
    }
}

extension Square.OrderReturnDiscount.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN_DISCOUNT": .unknownDiscount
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
        case .unknownDiscount: "UNKNOWN_DISCOUNT"
        case .fixedPercentage: "FIXED_PERCENTAGE"
        case .fixedAmount: "FIXED_AMOUNT"
        case .variablePercentage: "VARIABLE_PERCENTAGE"
        case .variableAmount: "VARIABLE_AMOUNT"
        case .other(let value): value
        }
    }
}

extension Square.OrderReturnDiscount.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OTHER_DISCOUNT_SCOPE": .otherDiscountScope
            case "LINE_ITEM": .lineItem
            case "ORDER": .order
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .otherDiscountScope: "OTHER_DISCOUNT_SCOPE"
        case .lineItem: "LINE_ITEM"
        case .order: "ORDER"
        case .other(let value): value
        }
    }
}

extension Square.OrderReturnDiscount {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknownDiscount
        case fixedPercentage
        case fixedAmount
        case variablePercentage
        case variableAmount
        case other(String)
    }
}

extension Square.OrderReturnDiscount {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case otherDiscountScope
        case lineItem
        case order
        case other(String)
    }
}
