public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderReturnServiceCharge: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var sourceServiceChargeUid: String?
        public var name: String?
        public var catalogObjectId: String?
        public var catalogVersion: Int64?
        public var percentage: String?
        public var amountMoney: Square.Money?
        public var appliedMoney: Square.Money?
        public var totalMoney: Square.Money?
        public var totalTaxMoney: Square.Money?
        public var calculationPhase: Square.OrderReturnServiceCharge.CalculationPhase?
        public var taxable: Bool?
        public var appliedTaxes: [Square.OrderLineItemAppliedTax]?
        public var treatmentType: Square.OrderReturnServiceCharge.TreatmentType?
        public var scope: Square.OrderReturnServiceCharge.Scope?
        public var type: Square.OrderReturnServiceCharge.TypeValue?

        public init(
            uid: String? = nil,
            sourceServiceChargeUid: String? = nil,
            name: String? = nil,
            catalogObjectId: String? = nil,
            catalogVersion: Int64? = nil,
            percentage: String? = nil,
            amountMoney: Square.Money? = nil,
            appliedMoney: Square.Money? = nil,
            totalMoney: Square.Money? = nil,
            totalTaxMoney: Square.Money? = nil,
            calculationPhase: Square.OrderReturnServiceCharge.CalculationPhase? = nil,
            taxable: Bool? = nil,
            appliedTaxes: [Square.OrderLineItemAppliedTax]? = nil,
            treatmentType: Square.OrderReturnServiceCharge.TreatmentType? = nil,
            scope: Square.OrderReturnServiceCharge.Scope? = nil,
            type: Square.OrderReturnServiceCharge.TypeValue? = nil
        ) {
            self.uid = uid
            self.sourceServiceChargeUid = sourceServiceChargeUid
            self.name = name
            self.catalogObjectId = catalogObjectId
            self.catalogVersion = catalogVersion
            self.percentage = percentage
            self.amountMoney = amountMoney
            self.appliedMoney = appliedMoney
            self.totalMoney = totalMoney
            self.totalTaxMoney = totalTaxMoney
            self.calculationPhase = calculationPhase
            self.taxable = taxable
            self.appliedTaxes = appliedTaxes
            self.treatmentType = treatmentType
            self.scope = scope
            self.type = type
        }
    }
}

extension Square.OrderReturnServiceCharge.CalculationPhase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUBTOTAL_PHASE": .subtotalPhase
            case "TOTAL_PHASE": .totalPhase
            case "APPORTIONED_PERCENTAGE_PHASE": .apportionedPercentagePhase
            case "APPORTIONED_AMOUNT_PHASE": .apportionedAmountPhase
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subtotalPhase: "SUBTOTAL_PHASE"
        case .totalPhase: "TOTAL_PHASE"
        case .apportionedPercentagePhase: "APPORTIONED_PERCENTAGE_PHASE"
        case .apportionedAmountPhase: "APPORTIONED_AMOUNT_PHASE"
        case .other(let value): value
        }
    }
}

extension Square.OrderReturnServiceCharge.TreatmentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LINE_ITEM_TREATMENT": .lineItemTreatment
            case "APPORTIONED_TREATMENT": .apportionedTreatment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lineItemTreatment: "LINE_ITEM_TREATMENT"
        case .apportionedTreatment: "APPORTIONED_TREATMENT"
        case .other(let value): value
        }
    }
}

extension Square.OrderReturnServiceCharge.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OTHER_SERVICE_CHARGE_SCOPE": .otherServiceChargeScope
            case "LINE_ITEM": .lineItem
            case "ORDER": .order
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .otherServiceChargeScope: "OTHER_SERVICE_CHARGE_SCOPE"
        case .lineItem: "LINE_ITEM"
        case .order: "ORDER"
        case .other(let value): value
        }
    }
}

extension Square.OrderReturnServiceCharge.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO_GRATUITY": .autoGratuity
            case "CUSTOM": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoGratuity: "AUTO_GRATUITY"
        case .custom: "CUSTOM"
        case .other(let value): value
        }
    }
}

extension Square.OrderReturnServiceCharge {
    public enum CalculationPhase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subtotalPhase
        case totalPhase
        case apportionedPercentagePhase
        case apportionedAmountPhase
        case other(String)
    }
}

extension Square.OrderReturnServiceCharge {
    public enum TreatmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lineItemTreatment
        case apportionedTreatment
        case other(String)
    }
}

extension Square.OrderReturnServiceCharge {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case otherServiceChargeScope
        case lineItem
        case order
        case other(String)
    }
}

extension Square.OrderReturnServiceCharge {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoGratuity
        case custom
        case other(String)
    }
}
